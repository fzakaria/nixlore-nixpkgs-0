From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: 1.6.0 -> 1.7.1-wayshot
Date: Wed, 11 Nov 2026 06:03:18 +0000
Message-ID: <586575.patch.9a6a0e898c00@nixpkgs.nixlore.dev>
In-Reply-To: <586575@nixpkgs.nixlore.dev>
References: <586575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586575/commits/9a6a0e898c0014b54b010ea689a2eb42f20e5304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 92beed983490..668d26e90975 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -24,13 +24,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayshot";
-  version = "1.6.0";
+  version = "1.7.1-wayshot";
 
   src = fetchFromGitHub {
     owner = "waycrate";
     repo = "wayshot";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MihZAAZ+K95jBE1gp0kne/+Z3rBUDqlphmyBI0FI1jE=";
+    hash = "sha256-UXDOK3GD1v+ZiNQ98Q22TnU+bSLAliiskAj4iCThRFY=";
   };
   nativeBuildInputs = [
     pkg-config
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [ wayland ] ++ lib.optional (selectorSupport || colorPickerSupport) pango;
 
-  cargoHash = "sha256-SAI+KXRV4E130ROmNyXraaO31D341CRWXGuIPV8depA=";
+  cargoHash = "sha256-abkedmr1tbrPVa1yp8mIlOciVbmAqN3A6Tz7HVGn5SY=";
 
   buildNoDefaultFeatures = true;
   buildFeatures =
