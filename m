From: "id3v1669" <git@id3v1669.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: 1.6.0 -> 1.7.1
Date: Sat, 05 Dec 2026 17:45:28 +0000
Message-ID: <598040.patch.a7a3bbd26eb3@nixpkgs.nixlore.dev>
In-Reply-To: <598040@nixpkgs.nixlore.dev>
References: <598040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598040/commits/a7a3bbd26eb36423b4b3a202f31ddd39193240ee
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 92beed983490..3786c1a304d3 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -24,13 +24,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayshot";
-  version = "1.6.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "waycrate";
     repo = "wayshot";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-MihZAAZ+K95jBE1gp0kne/+Z3rBUDqlphmyBI0FI1jE=";
+    rev = "v${finalAttrs.version}-wayshot";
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
