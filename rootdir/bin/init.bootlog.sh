#!/vendor/bin/sh
DIR=/metadata/bootlogs
MIRROR=/data/vendor/bootlogs
mkdir -p "$DIR" "$MIRROR"
chmod 0775 "$DIR" "$MIRROR"

# Snapshot dmesg immediately and mirror logs to /data/vendor/bootlogs every 5s for 90s
i=0
while [ "$i" -lt 18 ]; do
    /system/bin/dmesg > "$DIR/dmesg.txt"
    cp -f "$DIR"/* "$MIRROR"/ 2>/dev/null
    sync
    sleep 5
    i=$((i + 1))
done
