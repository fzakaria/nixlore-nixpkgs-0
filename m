From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-control: 0.5.4 -> 0.5.6
Date: Sun, 18 Oct 2026 17:58:44 +0000
Message-ID: <575687.patch.0e9cfed54a83@nixpkgs.nixlore.dev>
In-Reply-To: <575687@nixpkgs.nixlore.dev>
References: <575687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575687/commits/0e9cfed54a83d6f2255dd6ad91e2944f2f7c1f73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-control/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
index f3c0dc1471fb..82003c594993 100644
--- a/pkgs/by-name/fr/framework-control/package.nix
+++ b/pkgs/by-name/fr/framework-control/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "framework-control";
-  version = "0.5.4";
+  version = "0.5.6";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ozturkkl";
     repo = "framework-control";
     tag = finalAttrs.version;
-    hash = "sha256-YNqViisLHF00/XnQxoGNDwTbJybB4SFYPmhA0GbJgCk=";
+    hash = "sha256-FJ7u5EZt7aHueeWZ1DBNDv1/yw2Oz1EsweaNHLREFbs=";
   };
 
-  cargoHash = "sha256-vjWmgaG4qqlY67yvSx0W8NbqgUD5cEasdhVV+foZAQA=";
+  cargoHash = "sha256-saJnpj1wtw/w5LwPJcgYGP0FVxOihna0vJAbJrkw+t0=";
 
   cargoRoot = "service";
   buildAndTestSubdir = "service";
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   npmDeps = fetchNpmDeps {
     name = "framework-control-npm-deps";
     src = "${finalAttrs.src}/web";
-    hash = "sha256-zRKUAaqOiGsd5igrb7By43KsxLXhBY/HmhD8qVB6VlU=";
+    hash = "sha256-UbvEcHxKx/C/JgeEKkkqy8eUSgsHLTNiBw80CII7cUE=";
   };
 
   nativeBuildInputs = [
