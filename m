From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zed-editor: 0.205.5 -> 0.205.6
Date: Thu, 25 Sep 2025 01:47:33 +0000
Message-ID: <445924.patch.11aa5d80e712@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/11aa5d80e7122c76ed8522fe7164d4869fde9569
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.205.6
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 32c1ccfe50ce..347dcee605d3 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.205.5";
+  version = "0.205.6";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VdiZ4gxl1BgdAa5TsJvQOGlNszjl6pqtg7daueom5KE=";
+    hash = "sha256-eOGl6ptE9LG16z/POAHg66UPu8T97hYI4IvFSnW2D+o=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-scxpQTxdZHVhNmAavAIeG1rHzHx4I01HiSv+nc/YSTE=";
+  cargoHash = "sha256-Y5Fvv5hBQB0nl5SQknOgVTjGzqtX6NV0X2YVUYPNJB0=";
 
   nativeBuildInputs = [
     cmake
