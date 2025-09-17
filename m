From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimageio: 3.0.10.0 -> 3.0.10.1
Date: Wed, 17 Sep 2025 10:23:13 +0000
Message-ID: <443699.patch.ee6d0c6fc1ea@nixpkgs.nixlore.dev>
In-Reply-To: <443699@nixpkgs.nixlore.dev>
References: <443699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443699/commits/ee6d0c6fc1ea89f3d955e202dd5a6576525cf6e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimageio/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index a41ef68ff345..2501a26418ab 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -10,6 +10,7 @@
   libtiff,
   opencolorio,
   openexr,
+  openjph,
   robin-map,
   unzip,
   fmt,
@@ -17,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openimageio";
-  version = "3.0.10.0";
+  version = "3.0.10.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenImageIO";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WbzAYZEPH81FtG6I9jwKI5NJjnFSxIgkMpo3Gt/OIOQ=";
+    hash = "sha256-BBrzmukPfQVYR0CdfiYOxvPfIEXCj/45lQFRxl9Loc0=";
   };
 
   outputs = [
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     opencolorio
     openexr
+    openjph
     robin-map
   ];
 
