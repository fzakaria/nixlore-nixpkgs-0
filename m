From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nixos-vars: make logs slightly more consistent
Date: Wed, 29 Jul 2026 18:51:53 +0000
Message-ID: <547171.patch.28d78d0cccb3@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/28d78d0cccb3200c8cb94e8dd403fbcb7a1c5985
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py   | 2 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/generate.py | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
index ff72aa27a45f..50ec23a4e180 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
@@ -8,7 +8,7 @@ def deploy(args: VarsArgs, config: VarsConfig):
 	generate_vars(args, config)
 
 	print(
-		f"Running deploy scripts for {len(config.generatorBackends)} backends"
+		f"Running deploy scripts for {len(config.generatorBackends)} backends:"
 	)
 
 	for backend in config.generatorBackends.values():
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index 271f2029187d..b13514b7bc09 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -27,7 +27,7 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 	with tempfile.TemporaryDirectory() as temp:
 		temp = Path(temp)
 
-		print("Evaluating prompts")
+		print("Evaluating prompts:")
 
 		prompt_dir = temp / "prompts"
 		os.makedirs(prompt_dir)
