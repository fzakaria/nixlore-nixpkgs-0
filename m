From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: 0.38.0 -> 0.38.2
Date: Sun, 06 Dec 2026 15:34:17 +0000
Message-ID: <598349.patch.669d2dceeb7b@nixpkgs.nixlore.dev>
In-Reply-To: <598349@nixpkgs.nixlore.dev>
References: <598349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598349/commits/669d2dceeb7b542687981a29d7c2615d29ceb9cb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sebadob/rauthy/releases/tag/v0.38.1
https://github.com/sebadob/rauthy/releases/tag/v0.38.2
---
 pkgs/by-name/ra/rauthy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 3a070233b4a7..5e2ec0339b80 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -19,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
-  version = "0.38.0";
+  version = "0.38.2";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dgrr5kQb7cnvn1udOb+x23Cxt87Ci9edm3hli+mkvyo=";
+    hash = "sha256-tLIMasWYufv8k4xCct0I2Gsa+hQZZKrGHfcKqxSITDQ=";
   };
 
   nativeBuildInputs = [
@@ -49,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = "sha256-nPGCXSOFe0lMYBxHTKTy+3RI7Klbo//vdRVbET6QU/A=";
+    hash = "sha256-WbZRLzf/Z53dY9BlY4GMLF+O5KNPQsf34XVlxZOEQ1Q=";
   };
 
-  cargoHash = "sha256-T+VIcAlU0Udb24kr9YOmAYuouEbZkW9H5wV6D232tiA=";
+  cargoHash = "sha256-kGvofa7AW7dM2yEr5j62U71wVINkMjsyhpIwhjFbVZ8=";
 
   # Fetch the FIDO MDS blob from archive.org as it's otherwise unversioned and heavily ratelimited.
   fidoMdsBlob = fetchurl {
