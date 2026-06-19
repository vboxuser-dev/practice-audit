#!/bin/bash

USER_NAME=$1
ADMIN_EMAIL=$2

check_disk() {
	USED=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
	if [ "$USED" -gt 80 ]; then
		echo "[WARN] Диск занят: $USED%"
	else
		echo "[OK] Диск занят: $USED%"
	fi
}

check_user() {
	if grep -q "^$USER_NAME:" /etc/passwd; then
		echo "[OK] Пользователь $USER_NAME"
	else
		echo "[FAIL] Пользователь $USER_NAME"
	fi
}

check_file() {
	if [ -f "$1" ]; then
		echo "[OK] $1"
	else
		echo "[FAIL] $1"
	fi
}

echo "=== СИСТЕМНЫЙ АУДИТ ==="
echo "Администратор: $ADMIN_EMAIL"
echo "Дата: $(date)"
echo ""
echo "--- Диск ---"
check_disk
echo ""
echo "--- Пользователь ---"
check_user
echo ""
echo "--- Файлы ---"
check_file /etc/hosts
check_file /etc/nginx/nginx.conf
echo "=== АУДИТ ЗАВЕРШЁН ==="
