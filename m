From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-control: 0.5.4 -> 0.5.5
Date: Wed, 11 Nov 2026 22:21:08 +0000
Message-ID: <586939.patch.57f103b5d9c5@nixpkgs.nixlore.dev>
In-Reply-To: <586939@nixpkgs.nixlore.dev>
References: <586939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586939/commits/57f103b5d9c528ee82abdf0d6cd3e935ddcf3bc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-control/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
index 72d3240a4c21..853156a75d56 100644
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
+    hash = "sha256-GU7//aEjplqP+MoYtj3YB3YBB1iosioxPh1aiIUUDEc=";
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
+    hash = "sha256-2zyWsRLYzAanuAqHvvxoGEqPn6p1XPv+LUrHGVDGIrY=";
   };
 
   nativeBuildInputs = [
