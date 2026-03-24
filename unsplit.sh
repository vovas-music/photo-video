#!/usr/bin/env bash
# Reassemble split media files that were chunked to fit GitHub's 100MB limit.

set -euo pipefail
cd "$(dirname "$0")"

for first_part in Media/*.part_aa; do
  original="${first_part%.part_aa}"
  if [ -f "$original" ]; then
    echo "Skipping $original (already exists)"
    continue
  fi
  echo "Reassembling $original ..."
  cat "${original}.part_"* > "$original"
  echo "Done: $(du -h "$original" | cut -f1) $original"
done
