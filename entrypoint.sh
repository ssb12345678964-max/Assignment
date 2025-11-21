IMAGE_URL=$1
INPUT_FILENAME="input.jpg"
DARKNET_DIR="/opt/darknet"

echo "Downloading image from: $IMAGE_URL"

curl -sL "$IMAGE_URL" -o "$DARKNET_DIR/$INPUT_FILENAME"

if [ ! -f "$DARKNET_DIR/$INPUT_FILENAME" ]; then
    echo "Error: Failed to download image from $IMAGE_URL"
    exit 1
fi


cd "$DARKNET_DIR"

echo "Starting YOLOv3 detection..."
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights $INPUT_FILENAME

rm -f "$INPUT_FILENAME"