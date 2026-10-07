From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-control: 0.5.4 -> 0.5.5
Date: Wed, 07 Oct 2026 20:42:21 +0000
Message-ID: <571494.patch.fda2fb0f7f75@nixpkgs.nixlore.dev>
In-Reply-To: <571494@nixpkgs.nixlore.dev>
References: <571494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571494/commits/fda2fb0f7f7597235238f8ba571ab637b606ee0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-control/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
index f3c0dc1471fb..8716ed6227bc 100644
--- a/pkgs/by-name/fr/framework-control/package.nix
+++ b/pkgs/by-name/fr/framework-control/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "framework-control";
-  version = "0.5.4";
+  version = "0.5.5";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ozturkkl";
     repo = "framework-control";
     tag = finalAttrs.version;
-    hash = "sha256-YNqViisLHF00/XnQxoGNDwTbJybB4SFYPmhA0GbJgCk=";
+    hash = "sha256-IC6H0g/hdOZkRtAXAIjUhtbHMMoQKjbEvd3GmGlk22g=";
   };
 
-  cargoHash = "sha256-vjWmgaG4qqlY67yvSx0W8NbqgUD5cEasdhVV+foZAQA=";
+  cargoHash = "sha256-QZPYGhJ+8YkyCuqtDZbVjSXPrtIVHNVEwRhGk9DUzGM=";
 
   cargoRoot = "service";
   buildAndTestSubdir = "service";
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   npmDeps = fetchNpmDeps {
     name = "framework-control-npm-deps";
     src = "${finalAttrs.src}/web";
-    hash = "sha256-zRKUAaqOiGsd5igrb7By43KsxLXhBY/HmhD8qVB6VlU=";
+    hash = "sha256-mZjCvfDIb+yJyEE2mcadNro7sle5MycAC9Kn7OqXC0I=";
   };
 
   nativeBuildInputs = [
