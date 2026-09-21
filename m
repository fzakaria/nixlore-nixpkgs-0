From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various JUCE plugins: remove unneeded dependencies
Date: Mon, 21 Sep 2026 22:57:42 +0000
Message-ID: <565670.patch.febdb4187436@nixpkgs.nixlore.dev>
In-Reply-To: <565670@nixpkgs.nixlore.dev>
References: <565670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565670/commits/febdb4187436f589e21881e405d91d75caf3e076
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chow-tape-model/package.nix  | 12 ------------
 pkgs/by-name/ob/ob-xf/package.nix            |  2 --
 pkgs/by-name/so/socalabs-papu/package.nix    |  4 ----
 pkgs/by-name/so/socalabs-piano/package.nix   |  2 --
 pkgs/by-name/so/socalabs-rp2a03/package.nix  |  4 ----
 pkgs/by-name/so/socalabs-sid/package.nix     | 14 ++++----------
 pkgs/by-name/so/socalabs-sn76489/package.nix |  4 ----
 pkgs/by-name/so/socalabs-voc/package.nix     |  4 ----
 pkgs/by-name/zl/zlcompressor/package.nix     | 10 ----------
 pkgs/by-name/zl/zlequalizer/package.nix      | 12 ------------
 pkgs/by-name/zl/zlsplitter/package.nix       | 10 ----------
 11 files changed, 4 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index 56b4b1ce1ee8..eefab3a44916 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -2,15 +2,11 @@
   alsa-lib,
   at-spi2-core,
   cmake,
-  curl,
   dbus,
-  libepoxy,
   fetchFromGitHub,
   libglut,
   freetype,
-  gtk3,
   lib,
-  libGL,
   libxcursor,
   libxdmcp,
   libxext,
@@ -18,14 +14,12 @@
   libxrandr,
   libxtst,
   libdatrie,
-  libjack2,
   libpsl,
   libselinux,
   libsepol,
   libsysprof-capture,
   libthai,
   libuuid,
-  libxkbcommon,
   lv2,
   pkg-config,
   python3,
@@ -57,13 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     at-spi2-core
-    curl
     dbus
-    libepoxy
     libglut
     freetype
-    gtk3
-    libGL
     libxcursor
     libxdmcp
     libxext
@@ -71,14 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxtst
     libdatrie
-    libjack2
     libpsl
     libselinux
     libsepol
     libsysprof-capture
     libthai
     libuuid
-    libxkbcommon
     lv2
     python3
     sqlite
diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
index c0112305c657..cd4ee53d22a3 100644
--- a/pkgs/by-name/ob/ob-xf/package.nix
+++ b/pkgs/by-name/ob/ob-xf/package.nix
@@ -9,7 +9,6 @@
   freetype,
   fontconfig,
   libjack2,
-  libGL,
   libx11,
   libxcursor,
   libxext,
@@ -56,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fontconfig
     libjack2
-    libGL
     libx11
     libxcursor
     libxext
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 81a91b177029..b21a23edaef3 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -19,8 +19,6 @@
   xvfb,
   freetype,
   fontconfig,
-  expat,
-  libGL,
   libjack2,
   curl,
   ninja,
@@ -76,11 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     xvfb
-    libGL
     libjack2
     freetype
     fontconfig
-    expat
     curl
   ];
 
diff --git a/pkgs/by-name/so/socalabs-piano/package.nix b/pkgs/by-name/so/socalabs-piano/package.nix
index 562389ff2784..c47c5a59ec9c 100644
--- a/pkgs/by-name/so/socalabs-piano/package.nix
+++ b/pkgs/by-name/so/socalabs-piano/package.nix
@@ -15,7 +15,6 @@
   libxi,
   libxinerama,
   libxrandr,
-  expat,
   freetype,
   fontconfig,
   curl,
@@ -82,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    expat
     freetype
     fontconfig
     alsa-lib
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index d7cbbcba8998..093b7e03b5d0 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -18,8 +18,6 @@
   xvfb,
   freetype,
   fontconfig,
-  expat,
-  libGL,
   libjack2,
   curl,
   ninja,
@@ -73,11 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     xvfb
-    libGL
     libjack2
     freetype
     fontconfig
-    expat
     curl
   ];
 
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index b25ab3d9cf24..f2c4f8c5cd89 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   alsa-lib,
+  fontconfig,
   copyDesktopItems,
   makeDesktopItem,
   imagemagick,
@@ -17,20 +18,16 @@
   libx11,
   xvfb,
   freetype,
-  expat,
-  libGL,
   libjack2,
   curl,
-  webkitgtk_4_1,
+  libxext,
   libsysprof-capture,
   pcre2,
   util-linux,
   libselinux,
   libsepol,
   libthai,
-  libxkbcommon,
   libdatrie,
-  libepoxy,
   lerc,
   sqlite,
   ninja,
@@ -80,6 +77,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     alsa-lib
+    fontconfig
     libx11
     libxcomposite
     libxcursor
@@ -88,23 +86,19 @@ stdenv.mkDerivation {
     libxtst
     libxdmcp
     xvfb
-    libGL
     libjack2
     libsysprof-capture
     libselinux
     libsepol
     libthai
-    libxkbcommon
     libdatrie
-    libepoxy
     lerc
     freetype
     curl
-    webkitgtk_4_1
+    libxext
     pcre2
     util-linux
     sqlite
-    expat
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index e728dd901040..b1fb7df44b58 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -18,8 +18,6 @@
   xvfb,
   freetype,
   fontconfig,
-  expat,
-  libGL,
   libjack2,
   curl,
   ninja,
@@ -83,11 +81,9 @@ stdenv.mkDerivation {
     libxdmcp
     libxext
     xvfb
-    libGL
     libjack2
     freetype
     fontconfig
-    expat
     curl
   ];
 
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index c91d1e716bb9..66402133f7da 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -18,8 +18,6 @@
   xvfb,
   freetype,
   fontconfig,
-  expat,
-  libGL,
   libjack2,
   curl,
   ninja,
@@ -80,11 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     xvfb
-    libGL
     libjack2
     freetype
     fontconfig
-    expat
     curl
   ];
 
diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 9417c80aeb1a..d591491ea00d 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -13,18 +13,13 @@
 
   # buildInputs
   alsa-lib,
-  curl,
-  expat,
   fontconfig,
   freetype,
-  libGL,
   libxcursor,
   libxext,
   libxinerama,
   libxrandr,
-  libepoxy,
   libjack2,
-  libxkbcommon,
   lv2,
 }:
 
@@ -50,22 +45,17 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
   buildInputs = [
-    curl
-    expat
     fontconfig
     freetype
     lv2
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     alsa-lib
-    libGL
     libxcursor
     libxext
     libxinerama
     libxrandr
-    libepoxy
     libjack2
-    libxkbcommon
   ];
 
   # JUCE dlopen's these at runtime, crashes without them
diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
index 147a0e1f5634..14e756a9f183 100644
--- a/pkgs/by-name/zl/zlequalizer/package.nix
+++ b/pkgs/by-name/zl/zlequalizer/package.nix
@@ -14,18 +14,12 @@
 
   # buildInputs
   alsa-lib,
-  curl,
-  expat,
   fontconfig,
   freetype,
-  libGL,
   libxcursor,
   libxext,
   libxinerama,
   libxrandr,
-  libepoxy,
-  libjack2,
-  libxkbcommon,
   lv2,
   # Highway is built static-dispatch only upstream (HWY_COMPILE_ONLY_STATIC is
   # forced ON), so exactly one ISA is baked in -- there is no runtime dispatch.
@@ -67,22 +61,16 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
   buildInputs = [
-    curl
-    expat
     fontconfig
     freetype
     lv2
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     alsa-lib
-    libGL
     libxcursor
     libxext
     libxinerama
     libxrandr
-    libepoxy
-    libjack2
-    libxkbcommon
   ];
 
   env = lib.optionalAttrs clangStdenv.hostPlatform.isLinux {
diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index e9af8b1cdf60..903c46eff8ee 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -12,18 +12,13 @@
 
   # buildInputs
   alsa-lib,
-  curl,
-  expat,
   fontconfig,
   freetype,
-  libGL,
   libxcursor,
   libxext,
   libxinerama,
   libxrandr,
-  libepoxy,
   libjack2,
-  libxkbcommon,
   lv2,
 }:
 
@@ -48,22 +43,17 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
   buildInputs = [
-    curl
-    expat
     fontconfig
     freetype
     lv2
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     alsa-lib
-    libGL
     libxcursor
     libxext
     libxinerama
     libxrandr
-    libepoxy
     libjack2
-    libxkbcommon
   ];
 
   env = lib.optionalAttrs clangStdenv.hostPlatform.isLinux {
