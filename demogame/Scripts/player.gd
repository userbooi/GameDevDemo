extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var variable1 = 10

func TestFunction1(parameter1, parameter2, hello5):
	pass
	
func helloWorld():
	print("Hello World")
	
func lmao():
	pass
	
func organicChemistry(benzene):
	print("I hate it")

func _ready():
	print("Start game")
	
func _process(delta):
	if velocity.x == 0:
		$AnimatedSprite2D.play("idle")
	else:
		if velocity.x > 0:
			$AnimatedSprite2D.play("walk")
			$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.play("walk")
			$AnimatedSprite2D.flip_h = true
		

func _physics_process(delta: float) -> void:
	print("Running game")
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("moveLeft", "moveRight")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
