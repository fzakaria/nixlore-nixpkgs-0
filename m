From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] zed-editor: 0.205.6 -> 0.205.8
Date: Thu, 25 Sep 2025 01:47:34 +0000
Message-ID: <445924.patch.2baa5cb15c8c@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/2baa5cb15c8ca5dccaca05db029ba7619cb5f560
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.205.8
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 347dcee605d3..b04fc786b612 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.205.6";
+  version = "0.205.8";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eOGl6ptE9LG16z/POAHg66UPu8T97hYI4IvFSnW2D+o=";
+    hash = "sha256-SgbmObtSzwoDVq1l5i8QjXPpWHelLQEfdNDOF/vQ2fg=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-Y5Fvv5hBQB0nl5SQknOgVTjGzqtX6NV0X2YVUYPNJB0=";
+  cargoHash = "sha256-siFou+gGj0EpHpvXzzJWnSyM4DTbRmLx8i12NVimmhU=";
 
   nativeBuildInputs = [
     cmake
