extends Node2D

class_name Card

var id;
var value;
var foil;
var image = Image.new();
var texture = ImageTexture.new();
var amount = 0;

func createTexture(link: String) -> bool:
	var tex = load(link)
	if tex and tex is Texture2D:
		texture = tex
		print("✅ Texture loaded:", texture)
		return true
	else:
		print("❌ Failed to load texture from:", link)
		return false
	
func createImage(x, y, imageScale):
	if !is_texture_valid(texture):
		print("ERROR: texture is not valid")
		return
	var sprite = Sprite2D.new()
	sprite.texture = texture 
	add_child(sprite)
	sprite.position = Vector2(x, y)
	sprite.scale = Vector2(imageScale, imageScale)
	sprite.name = self.name + "sprite"
	
func is_texture_valid(tex) -> bool:
	return tex and tex is Texture2D and tex.get_width() > 0

func deleteChildren():
	for child in self.get_children():
		child.queue_free()
	pass


func _ready():
	if not Global._inv.any(func(c): return c.name == self.name):
		Global._inv.append(self)
