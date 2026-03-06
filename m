From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop marcweber
Date: Fri, 06 Mar 2026 16:37:12 +0000
Message-ID: <497262.patch.6be279f84cfa@nixpkgs.nixlore.dev>
In-Reply-To: <497262@nixpkgs.nixlore.dev>
References: <497262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497262/commits/6be279f84cfa2580e6eed6b6cc143e0f3a6f9a3c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                     | 6 ------
 maintainers/scripts/vanity-manual-equalities.txt    | 1 -
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 -
 pkgs/by-name/af/afuse/package.nix                   | 2 +-
 pkgs/by-name/al/alchemy/package.nix                 | 2 +-
 pkgs/by-name/al/alsa-plugins/package.nix            | 2 +-
 pkgs/by-name/au/aubio/package.nix                   | 1 -
 pkgs/by-name/bo/boolstuff/package.nix               | 2 +-
 pkgs/by-name/cc/ccrtp/package.nix                   | 2 +-
 pkgs/by-name/ci/cinelerra/package.nix               | 2 +-
 pkgs/by-name/co/colord/package.nix                  | 2 +-
 pkgs/by-name/cs/csound/package.nix                  | 2 +-
 pkgs/by-name/de/debootstrap/package.nix             | 2 +-
 pkgs/by-name/gd/gdal/package.nix                    | 1 -
 pkgs/by-name/gl/glfw2/package.nix                   | 2 +-
 pkgs/by-name/gl/glfw3/package.nix                   | 1 -
 pkgs/by-name/gr/grip/package.nix                    | 2 +-
 pkgs/by-name/gu/gusb/package.nix                    | 2 +-
 pkgs/by-name/in/inotify-tools/package.nix           | 1 -
 pkgs/by-name/ja/jackmeter/package.nix               | 2 +-
 pkgs/by-name/li/libdnet/package.nix                 | 2 +-
 pkgs/by-name/li/libgeotiff/package.nix              | 2 +-
 pkgs/by-name/li/libharu/package.nix                 | 2 +-
 pkgs/by-name/li/liblo/package.nix                   | 2 +-
 pkgs/by-name/li/libmng/package.nix                  | 2 +-
 pkgs/by-name/li/lilypond/package.nix                | 1 -
 pkgs/by-name/lr/lrdf/package.nix                    | 2 +-
 pkgs/by-name/ne/neko/package.nix                    | 1 -
 pkgs/by-name/op/openjump/package.nix                | 2 +-
 pkgs/by-name/pa/partclone/package.nix               | 2 +-
 pkgs/by-name/pa/partimage/package.nix               | 2 +-
 pkgs/by-name/pl/plotutils/package.nix               | 2 +-
 pkgs/by-name/ps/pstoedit/package.nix                | 2 +-
 pkgs/by-name/ru/rubberband/package.nix              | 2 +-
 pkgs/by-name/so/sonic-visualiser/package.nix        | 2 +-
 pkgs/by-name/so/sox/package.nix                     | 2 +-
 pkgs/by-name/st/storeBackup/package.nix             | 2 +-
 pkgs/by-name/st/stun/package.nix                    | 1 -
 pkgs/by-name/sv/svnfs/package.nix                   | 2 +-
 pkgs/by-name/ta/taskwarrior2/package.nix            | 1 -
 pkgs/by-name/ta/taskwarrior3/package.nix            | 1 -
 pkgs/by-name/te/texi2html/package.nix               | 2 +-
 pkgs/by-name/ti/timidity/package.nix                | 2 +-
 pkgs/by-name/to/top-git/package.nix                 | 2 +-
 pkgs/by-name/us/usb-modeswitch/package.nix          | 1 -
 pkgs/by-name/va/vamp-plugin-sdk/package.nix         | 2 +-
 pkgs/by-name/ya/yate/package.nix                    | 2 +-
 pkgs/development/compilers/haxe/default.nix         | 1 -
 pkgs/development/libraries/librdf/raptor2.nix       | 2 +-
 pkgs/development/libraries/librdf/rasqal.nix        | 2 +-
 pkgs/os-specific/linux/wpa_supplicant/default.nix   | 3 +--
 pkgs/servers/firebird/default.nix                   | 1 -
 pkgs/servers/sql/postgresql/ext/postgis.nix         | 2 +-
 53 files changed, 38 insertions(+), 59 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d6e278b5f87e..c53c1e7a1919 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16330,12 +16330,6 @@
     githubId = 5526;
     name = "Marcus Ramberg";
   };
-  marcweber = {
-    email = "marco-oweber@gmx.de";
-    github = "MarcWeber";
-    githubId = 34086;
-    name = "Marc Weber";
-  };
   marenz = {
     email = "marenz@arkom.men";
     github = "marenz2569";
diff --git a/maintainers/scripts/vanity-manual-equalities.txt b/maintainers/scripts/vanity-manual-equalities.txt
index 4a7bc3aea44e..f277e6e1a93b 100644
--- a/maintainers/scripts/vanity-manual-equalities.txt
+++ b/maintainers/scripts/vanity-manual-equalities.txt
@@ -2,6 +2,5 @@ viric	viriketo@gmail.com
 Pjotr Prins	pjotr.public01@thebird.nl
 Pjotr Prins	pjotr.public05@thebird.nl
 Wouter den Breejen	wbreejen
-MarcWeber	marcweber
 Ricardo Correia	Ricardo M. Correia
 ertesx@gmx.de	ertes
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a7586745c6c1..c00f5f6e95c0 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4362,7 +4362,6 @@ assertNoAdditions {
       homepage = "https://github.com/Valloric/YouCompleteMe";
       license = lib.licenses.gpl3;
       maintainers = with lib.maintainers; [
-        marcweber
         mel
       ];
       platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/af/afuse/package.nix b/pkgs/by-name/af/afuse/package.nix
index 221a7aa379a3..23bf4c095eb9 100644
--- a/pkgs/by-name/af/afuse/package.nix
+++ b/pkgs/by-name/af/afuse/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Automounter in userspace";
     homepage = "https://github.com/pcarrier/afuse";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/al/alchemy/package.nix b/pkgs/by-name/al/alchemy/package.nix
index 6fa02bc2ff38..fa4a49259b81 100644
--- a/pkgs/by-name/al/alchemy/package.nix
+++ b/pkgs/by-name/al/alchemy/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://al.chemy.org/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "alchemy";
   };
diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index 2de2ded62a73..8d3a46297492 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus # attributes.m4 & usb_stream.h
     ];
 
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/au/aubio/package.nix b/pkgs/by-name/au/aubio/package.nix
index d450b9ec742f..26dc445bacd2 100644
--- a/pkgs/by-name/au/aubio/package.nix
+++ b/pkgs/by-name/au/aubio/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://aubio.org/";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [
-      marcweber
       fpletz
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/bo/boolstuff/package.nix b/pkgs/by-name/bo/boolstuff/package.nix
index f7657cb0b849..db971b86e205 100644
--- a/pkgs/by-name/bo/boolstuff/package.nix
+++ b/pkgs/by-name/bo/boolstuff/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for operations on boolean expression binary trees";
     homepage = "http://perso.b2b2c.ca/~sarrazip/dev/boolstuff.html";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     mainProgram = "booldnf";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/cc/ccrtp/package.nix b/pkgs/by-name/cc/ccrtp/package.nix
index 60bd79c01f49..d4acfd17069c 100644
--- a/pkgs/by-name/cc/ccrtp/package.nix
+++ b/pkgs/by-name/cc/ccrtp/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Implementation of the IETF real-time transport protocol (RTP)";
     homepage = "https://www.gnu.org/software/ccrtp/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index 89efbd0a8de3..0d309ca98de9 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation {
     description = "Professional video editing and compositing environment (community version)";
     homepage = "http://cinelerra-cv.wikidot.com/";
     mainProgram = "cinelerracv";
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Only;
     # https://github.com/cinelerra-cv-team/cinelerra-cv/issues/3
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index ea40324d8a73..d7f21b18bff0 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "System service to manage, install and generate color profiles to accurately color manage input and output devices";
     homepage = "https://www.freedesktop.org/software/colord/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
index a129fdcdcb1b..49d990b2a6e8 100644
--- a/pkgs/by-name/cs/csound/package.nix
+++ b/pkgs/by-name/cs/csound/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Sound design, audio synthesis, and signal processing system, providing facilities for music composition and performance on all major operating systems and platforms";
     homepage = "https://csound.com/";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/de/debootstrap/package.nix b/pkgs/by-name/de/debootstrap/package.nix
index 3a394ec99974..d34e45cde593 100644
--- a/pkgs/by-name/de/debootstrap/package.nix
+++ b/pkgs/by-name/de/debootstrap/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to create a Debian system in a chroot";
     homepage = "https://wiki.debian.org/Debootstrap";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "debootstrap";
   };
diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 011aa5a3f941..bab449bfdfd5 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -318,7 +318,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gdal.org/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      marcweber
       dotlambda
     ];
     teams = [ lib.teams.geospatial ];
diff --git a/pkgs/by-name/gl/glfw2/package.nix b/pkgs/by-name/gl/glfw2/package.nix
index fb59752adba1..3f080a67fd95 100644
--- a/pkgs/by-name/gl/glfw2/package.nix
+++ b/pkgs/by-name/gl/glfw2/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
     homepage = "https://glfw.sourceforge.net/";
     license = lib.licenses.zlib;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 19893ccf8590..31eb1b0af49e 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation {
     homepage = "https://www.glfw.org/";
     license = lib.licenses.zlib;
     maintainers = with lib.maintainers; [
-      marcweber
       Scrumplex
       twey
     ];
diff --git a/pkgs/by-name/gr/grip/package.nix b/pkgs/by-name/gr/grip/package.nix
index 2d504a9b1d75..cf6e475ab7f6 100644
--- a/pkgs/by-name/gr/grip/package.nix
+++ b/pkgs/by-name/gr/grip/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/grip/";
     license = lib.licenses.gpl2Plus;
 
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "grip";
   };
diff --git a/pkgs/by-name/gu/gusb/package.nix b/pkgs/by-name/gu/gusb/package.nix
index 9449c69ca5aa..b01a48e2c96a 100644
--- a/pkgs/by-name/gu/gusb/package.nix
+++ b/pkgs/by-name/gu/gusb/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     mainProgram = "gusbcmd";
     homepage = "https://github.com/hughsie/libgusb";
     license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index cde4f7bae819..2a574a789d8e 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/inotify-tools/inotify-tools/wiki";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      marcweber
       pSub
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ja/jackmeter/package.nix b/pkgs/by-name/ja/jackmeter/package.nix
index f1635b1cf2ab..b838578acea0 100644
--- a/pkgs/by-name/ja/jackmeter/package.nix
+++ b/pkgs/by-name/ja/jackmeter/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Console jack loudness meter";
     homepage = "https://www.aelius.com/njh/jackmeter/";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "jack_meter";
   };
diff --git a/pkgs/by-name/li/libdnet/package.nix b/pkgs/by-name/li/libdnet/package.nix
index dae167de5c86..dafafa12de7c 100644
--- a/pkgs/by-name/li/libdnet/package.nix
+++ b/pkgs/by-name/li/libdnet/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Provides a simplified, portable interface to several low-level networking routines";
     homepage = "https://github.com/dugsong/libdnet";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/li/libgeotiff/package.nix b/pkgs/by-name/li/libgeotiff/package.nix
index 6ae5462a4bce..f6e2fb217116 100644
--- a/pkgs/by-name/li/libgeotiff/package.nix
+++ b/pkgs/by-name/li/libgeotiff/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OSGeo/libgeotiff";
     changelog = "https://github.com/OSGeo/libgeotiff/blob/${finalAttrs.src.rev}/libgeotiff/NEWS";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     teams = [ lib.teams.geospatial ];
     platforms = with lib.platforms; linux ++ darwin;
   };
diff --git a/pkgs/by-name/li/libharu/package.nix b/pkgs/by-name/li/libharu/package.nix
index 9e962062410f..1aebba7f89d4 100644
--- a/pkgs/by-name/li/libharu/package.nix
+++ b/pkgs/by-name/li/libharu/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross platform, open source library for generating PDF files";
     homepage = "http://libharu.org/";
     license = lib.licenses.zlib;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index e9a3ab07f833..a959fe220bda 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight library to handle the sending and receiving of messages according to the Open Sound Control (OSC) protocol";
     homepage = "https://sourceforge.net/projects/liblo";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/by-name/li/libmng/package.nix b/pkgs/by-name/li/libmng/package.nix
index 7c311e412e39..13b8b2fc4e9a 100644
--- a/pkgs/by-name/li/libmng/package.nix
+++ b/pkgs/by-name/li/libmng/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Reference library for reading, displaying, writing and examining Multiple-Image Network Graphics";
     homepage = "http://www.libmng.com";
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
index 3c583d8d96e9..60e7f2deb45c 100644
--- a/pkgs/by-name/li/lilypond/package.nix
+++ b/pkgs/by-name/li/lilypond/package.nix
@@ -141,7 +141,6 @@ stdenv.mkDerivation (finalAttrs: {
       ofl # mf/
     ];
     maintainers = with lib.maintainers; [
-      marcweber
       yurrriq
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/lr/lrdf/package.nix b/pkgs/by-name/lr/lrdf/package.nix
index 06a4f6bc6a83..e166f11c84a9 100644
--- a/pkgs/by-name/lr/lrdf/package.nix
+++ b/pkgs/by-name/lr/lrdf/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight RDF library with special support for LADSPA plugins";
     homepage = "https://sourceforge.net/projects/lrdf/";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ne/neko/package.nix b/pkgs/by-name/ne/neko/package.nix
index b2702962fc73..02478b263807 100644
--- a/pkgs/by-name/ne/neko/package.nix
+++ b/pkgs/by-name/ne/neko/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.boehmGC # boehm gc
     ];
     maintainers = with lib.maintainers; [
-      marcweber
       locallycompact
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/op/openjump/package.nix b/pkgs/by-name/op/openjump/package.nix
index 68e3aaaa3995..793cd43505dd 100644
--- a/pkgs/by-name/op/openjump/package.nix
+++ b/pkgs/by-name/op/openjump/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.openjump.org/";
     license = lib.licenses.gpl2;
     mainProgram = "OpenJump";
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     teams = [ lib.teams.geospatial ];
     platforms = jre.meta.platforms;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index b916efa8979c..a117261edd63 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://partclone.org";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/pa/partimage/package.nix b/pkgs/by-name/pa/partimage/package.nix
index 860204a046ac..f986fd67f2ff 100644
--- a/pkgs/by-name/pa/partimage/package.nix
+++ b/pkgs/by-name/pa/partimage/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Opensource disk backup software";
     homepage = "https://www.partimage.org";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/pl/plotutils/package.nix b/pkgs/by-name/pl/plotutils/package.nix
index 3eb0d52a631d..63c7b13f2820 100644
--- a/pkgs/by-name/pl/plotutils/package.nix
+++ b/pkgs/by-name/pl/plotutils/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/plotutils/";
 
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ps/pstoedit/package.nix b/pkgs/by-name/ps/pstoedit/package.nix
index 69082a5bc9f4..3442174e6b8c 100644
--- a/pkgs/by-name/ps/pstoedit/package.nix
+++ b/pkgs/by-name/ps/pstoedit/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Translates PostScript and PDF graphics into other vector formats";
     homepage = "https://sourceforge.net/projects/pstoedit/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "pstoedit";
   };
diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 28dc12e0a317..1230a0cf3817 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://breakfastquay.com/rubberband/";
     # commercial license available as well, see homepage. You'll get some more optimized routines
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/so/sonic-visualiser/package.nix b/pkgs/by-name/so/sonic-visualiser/package.nix
index 871f2893ca1f..c7d1f91a573a 100644
--- a/pkgs/by-name/so/sonic-visualiser/package.nix
+++ b/pkgs/by-name/so/sonic-visualiser/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "View and analyse contents of music audio files";
     homepage = "https://www.sonicvisualiser.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
index f30063b4e102..ff27759ea250 100644
--- a/pkgs/by-name/so/sox/package.nix
+++ b/pkgs/by-name/so/sox/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Sample Rate Converter for audio";
     homepage = "https://sox.sourceforge.net/";
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     license = if enableAMR then lib.licenses.unfree else lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/st/storeBackup/package.nix b/pkgs/by-name/st/storeBackup/package.nix
index d73deb4046f5..388c59b2302a 100644
--- a/pkgs/by-name/st/storeBackup/package.nix
+++ b/pkgs/by-name/st/storeBackup/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Backup suite that stores files on other disks";
     homepage = "https://savannah.nongnu.org/projects/storebackup";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/st/stun/package.nix b/pkgs/by-name/st/stun/package.nix
index 7e5a20b8164c..361feb7bbd20 100644
--- a/pkgs/by-name/st/stun/package.nix
+++ b/pkgs/by-name/st/stun/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/stun/";
     license = lib.licenses.vsl10;
     maintainers = with lib.maintainers; [
-      marcweber
       obadz
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sv/svnfs/package.nix b/pkgs/by-name/sv/svnfs/package.nix
index d955b25b5a41..a6a9e5e148ea 100644
--- a/pkgs/by-name/sv/svnfs/package.nix
+++ b/pkgs/by-name/sv/svnfs/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "FUSE filesystem for accessing Subversion repositories";
     homepage = "https://www.jmadden.eu/index.php/svnfs/";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "svnfs";
   };
diff --git a/pkgs/by-name/ta/taskwarrior2/package.nix b/pkgs/by-name/ta/taskwarrior2/package.nix
index 2bf41e3c7010..53e4ce97e3a4 100644
--- a/pkgs/by-name/ta/taskwarrior2/package.nix
+++ b/pkgs/by-name/ta/taskwarrior2/package.nix
@@ -76,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://taskwarrior.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      marcweber
       oxalica
       Necior
     ];
diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 9a1c94241827..895488f43683 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://taskwarrior.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      marcweber
       oxalica
       mlaradji
       doronbehar
diff --git a/pkgs/by-name/te/texi2html/package.nix b/pkgs/by-name/te/texi2html/package.nix
index 6efe57a9a135..2302327fca3c 100644
--- a/pkgs/by-name/te/texi2html/package.nix
+++ b/pkgs/by-name/te/texi2html/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "texi2html";
     homepage = "https://www.nongnu.org/texi2html/";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ti/timidity/package.nix b/pkgs/by-name/ti/timidity/package.nix
index 1d26190c5b52..c346a9eeec90 100644
--- a/pkgs/by-name/ti/timidity/package.nix
+++ b/pkgs/by-name/ti/timidity/package.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/timidity/";
     license = lib.licenses.gpl2Plus;
     description = "Software MIDI renderer";
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "timidity";
   };
diff --git a/pkgs/by-name/to/top-git/package.nix b/pkgs/by-name/to/top-git/package.nix
index 89efc6908f7f..9511ff17d862 100644
--- a/pkgs/by-name/to/top-git/package.nix
+++ b/pkgs/by-name/to/top-git/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/mackyle/topgit";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/us/usb-modeswitch/package.nix b/pkgs/by-name/us/usb-modeswitch/package.nix
index 3fd460f0b7a0..8f2d9f9da4f5 100644
--- a/pkgs/by-name/us/usb-modeswitch/package.nix
+++ b/pkgs/by-name/us/usb-modeswitch/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Mode switching tool for controlling 'multi-mode' USB devices";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [
-      marcweber
       peterhoeg
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/va/vamp-plugin-sdk/package.nix b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
index 5acf17b4aab1..12505f1b42e9 100644
--- a/pkgs/by-name/va/vamp-plugin-sdk/package.nix
+++ b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Audio processing plugin system for plugins that extract descriptive information from audio data";
     homepage = "https://vamp-plugins.org/";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ya/yate/package.nix b/pkgs/by-name/ya/yate/package.nix
index 0552de4f0767..743171270e9f 100644
--- a/pkgs/by-name/ya/yate/package.nix
+++ b/pkgs/by-name/ya/yate/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Yate's license is GPL with an exception for linking with
     # OpenH323 and PWlib (licensed under MPL).
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.marcweber ];
+    maintainers = [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index b2d636fd488b..a103221b85b9 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -142,7 +142,6 @@ let
           mit
         ]; # based on upstream opam file
         maintainers = [
-          lib.maintainers.marcweber
           lib.maintainers.locallycompact
           lib.maintainers.logo
           lib.maintainers.bwkam
diff --git a/pkgs/development/libraries/librdf/raptor2.nix b/pkgs/development/libraries/librdf/raptor2.nix
index a8d63d13125a..d0bbc728b7eb 100644
--- a/pkgs/development/libraries/librdf/raptor2.nix
+++ b/pkgs/development/libraries/librdf/raptor2.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
       lgpl21
       asl20
     ];
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/libraries/librdf/rasqal.nix b/pkgs/development/libraries/librdf/rasqal.nix
index 1cc684ae5d30..93f08ec71315 100644
--- a/pkgs/development/libraries/librdf/rasqal.nix
+++ b/pkgs/development/libraries/librdf/rasqal.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21
       asl20
     ];
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "rasqal" ];
   };
diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index b89c9ab5f3d1..64c3e9c0bf75 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -175,8 +175,7 @@ stdenv.mkDerivation rec {
     homepage = "https://w1.fi/wpa_supplicant/";
     description = "Tool for connecting to WPA and WPA2-protected wireless networks";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      marcweber
+    maintainers = [
     ];
     platforms = lib.platforms.linux;
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "w1.fi" version;
diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index da7146611cd3..064edf0fb575 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -29,7 +29,6 @@ let
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [
         bbenno
-        marcweber
       ];
     };
 
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 8d5239aee2fa..7a0dd21c3c03 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -170,7 +170,7 @@ postgresqlBuildExtension (finalAttrs: {
     homepage = "https://postgis.net/";
     changelog = "https://git.osgeo.org/postgis/postgis/raw/tag/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ marcweber ];
+    maintainers = [ ];
     teams = [ lib.teams.geospatial ];
     inherit (postgresql.meta) platforms;
   };
