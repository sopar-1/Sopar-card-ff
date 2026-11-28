#!/data/data/com.termux/files/usr/bin/bash
# Publikasi: commit semua perubahan + push ke GitHub Pages
set -e
cd "$(dirname "$0")"
msg="${1:-update: $(date '+%Y-%m-%d %H:%M')}"
git add -A
if git diff --cached --quiet; then
  echo "Tidak ada perubahan."
else
  git -c user.name="sopar-1" -c user.email="sopar-1@users.noreply.github.com" \
    commit -m "$msg" >/dev/null
  echo "✔ commit: $msg"
fi
git push origin main
echo "✔ terkirim. Live ~1 menit di:"
echo "  https://sopar-1.github.io/Sopar-card-ff/"
