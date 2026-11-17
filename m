From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: use correct fdk license
Date: Tue, 17 Nov 2026 16:05:30 +0000
Message-ID: <589567.patch.361ac10d7c77@nixpkgs.nixlore.dev>
In-Reply-To: <589567@nixpkgs.nixlore.dev>
References: <589567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589567/commits/361ac10d7c77f0323e3daa179c8e9f890453e681
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilo/package.nix        | 2 +-
 pkgs/by-name/mm/mmtisobmff/package.nix | 2 +-
 pkgs/by-name/mp/mpeghdec/package.nix   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/il/ilo/package.nix b/pkgs/by-name/il/ilo/package.nix
index 500ab580ab5a..db91bc1ba328 100644
--- a/pkgs/by-name/il/ilo/package.nix
+++ b/pkgs/by-name/il/ilo/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Collection of helpful datatypes and algorithms for MPEG-H software";
     homepage = "https://github.com/Fraunhofer-IIS/ilo";
-    license = lib.licenses.fraunhofer-fdk;
+    license = lib.licenses.fraunhofer-fdk-mpeg-h;
     maintainers = [ lib.maintainers.jopejoe1 ];
     pkgConfigModules = [ "ilo" ];
   };
diff --git a/pkgs/by-name/mm/mmtisobmff/package.nix b/pkgs/by-name/mm/mmtisobmff/package.nix
index 87da2831758a..feba69a6f5ca 100644
--- a/pkgs/by-name/mm/mmtisobmff/package.nix
+++ b/pkgs/by-name/mm/mmtisobmff/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "ISOBMFF reader and writer library with MPEG-H 3D Audio support";
     homepage = "https://github.com/Fraunhofer-IIS/mmtisobmff";
-    license = lib.licenses.fraunhofer-fdk;
+    license = lib.licenses.fraunhofer-fdk-mpeg-h;
     maintainers = [ lib.maintainers.jopejoe1 ];
     pkgConfigModules = [ "mmtisobmff" ];
   };
diff --git a/pkgs/by-name/mp/mpeghdec/package.nix b/pkgs/by-name/mp/mpeghdec/package.nix
index 97e87d464459..bee5202c101f 100644
--- a/pkgs/by-name/mp/mpeghdec/package.nix
+++ b/pkgs/by-name/mp/mpeghdec/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C/C++ implementation of the MPEG-H Audio standard as defined in ISO/IEC 23008-3:2022";
     homepage = "https://github.com/Fraunhofer-IIS/mpeghdec";
-    license = lib.licenses.fraunhofer-fdk;
+    license = lib.licenses.fraunhofer-fdk-mpeg-h;
     maintainers = [ lib.maintainers.jopejoe1 ];
     pkgConfigModules = [ "mpeghdec" ];
   };
