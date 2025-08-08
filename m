From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ansel: add missing dependencies
Date: Fri, 08 Aug 2025 20:20:10 +0000
Message-ID: <432089.patch.35bb4a9dac05@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089/commits/35bb4a9dac05c2ff5faabf109ec83f5568afb5a5
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 34cad1d4f353..f8b85d6b96af 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -20,6 +20,7 @@
   json-glib,
   lcms,
   lensfun,
+  lerc,
   lib,
   libaom,
   libavif,
@@ -36,6 +37,7 @@
   libsecret,
   libselinux,
   libsepol,
+  libsoup_3,
   libsysprof-capture,
   libthai,
   libwebp,
@@ -43,6 +45,7 @@
   libxkbcommon,
   libxml2,
   libXtst,
+  llvmPackages,
   openexr,
   openjpeg,
   osm-gps-map,
@@ -102,6 +105,7 @@ stdenv.mkDerivation {
     desktop-file-utils
     exiftool
     intltool
+    llvmPackages.llvm
     pkg-config
     perlPackages.perl
     python3Packages.jsonschema
@@ -126,6 +130,7 @@ stdenv.mkDerivation {
     jasper
     lcms
     lensfun
+    lerc
     libaom
     libavif
     libdatrie
@@ -141,6 +146,7 @@ stdenv.mkDerivation {
     libsecret
     libselinux
     libsepol
+    libsoup_3
     libsysprof-capture
     libthai
     libwebp
