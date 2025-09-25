From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] zed-editor: 0.205.9 -> 0.206.6
Date: Thu, 25 Sep 2025 01:47:36 +0000
Message-ID: <445924.patch.2450aff48e0a@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/2450aff48e0a1139e8957b20f974444160ca78fd
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.206.6
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 0460a1096fe3..8e1ccdfa9ad9 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.205.9";
+  version = "0.206.6";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CK298GxbdWptcwcy6Rx0KDbplSGjx+4+p/3msxZ9ocI=";
+    hash = "sha256-FF4KHTvSHKlAybHszkv92rNVuUDHI9a3mUpFiA6tUVo=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-R7CDgUHvn59uVHc+nASRA6hgmQhsSZNoNaGqgpzULFM=";
+  cargoHash = "sha256-toAzzsS2+EvcOg2c+8cXpt5RU6xnmFwngBSDn/fjYlU=";
 
   nativeBuildInputs = [
     cmake
