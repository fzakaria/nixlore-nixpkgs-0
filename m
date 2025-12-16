From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.2.20 -> 0.2.22
Date: Tue, 16 Dec 2025 13:17:14 +0000
Message-ID: <471341.patch.85841b79eb81@nixpkgs.nixlore.dev>
In-Reply-To: <471341@nixpkgs.nixlore.dev>
References: <471341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471341/commits/85841b79eb81b4b878e33c09d6c1a7c8657de599
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 1a75ac6c5e06..702a4a0f2a4d 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.2.20";
+  version = "0.2.22";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AZyYjgUd2dGnBUHwo/cPagFE8IJmzsgMLwebTypLAgE=";
+    hash = "sha256-R6wOGla4V7XTAS6OaKLxiyzPoSKvQrbU3Pmkb3ngR3A=";
   };
 
-  cargoHash = "sha256-a1yBu4MuyR0veBSQAUdaE/9rB04i6RVJ/NdWNmpRzmM=";
+  cargoHash = "sha256-8hT1Chci1Kt8R4+a1XKDklr1h/f2tq9k+J7qLEaJvhs=";
 
   nativeCheckInputs = [
     git
@@ -65,10 +65,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "rust::additional_dependencies_cli"
     "rust::rustup_installer"
     "rust::remote_hooks"
+    "rust::remote_hook_non_workspace"
     "rust::remote_hooks_with_lib_deps"
     "unsupported::unsupported_language"
     # "meta_hooks"
     "reuse_env"
+    "workspace_install_hooks"
     "docker::docker"
     "docker::workspace_docker"
     "docker_image::docker_image"
