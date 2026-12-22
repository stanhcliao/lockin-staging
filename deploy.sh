#!/bin/bash
set -e
cp -r /var/www/html /home/ubuntu/html_backup_$(date +%Y%m%d_%H%M%S)
curl -fsSL -o /tmp/prod.tar.gz https://raw.githubusercontent.com/stanhcliao/lockin-staging/main/prod.tar.gz
tar -mxzf /tmp/prod.tar.gz -C /var/www/html
echo "=== DEPLOY DONE ==="
