From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] various: rename references from libXrender to libxrender
Date: Thu, 05 Feb 2026 21:16:14 +0000
Message-ID: <487427.patch.f6901553960d@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/f6901553960dfff54954dfe798d57358a74564fd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../editors/android-studio-for-platform/common.nix        | 4 ++--
 pkgs/applications/editors/android-studio/common.nix       | 4 ++--
 pkgs/applications/editors/eclipse/build-eclipse.nix       | 6 +++---
 pkgs/applications/editors/eclipse/default.nix             | 4 ++--
 .../graphics/unigine-superposition/default.nix            | 6 +++---
 pkgs/applications/misc/googleearth-pro/default.nix        | 4 ++--
 .../networking/instant-messengers/discord/linux.nix       | 4 ++--
 .../telegram/telegram-desktop/tg_owt.nix                  | 4 ++--
 pkgs/applications/office/softmaker/generic.nix            | 4 ++--
 pkgs/applications/science/electronics/eagle/eagle.nix     | 6 +++---
 .../terminal-emulators/rxvt-unicode/default.nix           | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix        | 4 ++--
 pkgs/applications/video/vdr/xineliboutput/default.nix     | 4 ++--
 pkgs/applications/window-managers/evilwm/default.nix      | 4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix               | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                   | 4 ++--
 pkgs/by-name/al/alock/package.nix                         | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                     | 4 ++--
 pkgs/by-name/bl/blender/package.nix                       | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                      | 4 ++--
 pkgs/by-name/ca/cairo/package.nix                         | 4 ++--
 pkgs/by-name/ce/cemu/package.nix                          | 4 ++--
 pkgs/by-name/cl/clanlib/package.nix                       | 4 ++--
 pkgs/by-name/di/distrho-ports/package.nix                 | 4 ++--
 pkgs/by-name/ec/eclipse-mat/package.nix                   | 6 +++---
 pkgs/by-name/fe/feishu/package.nix                        | 4 ++--
 pkgs/by-name/fi/find-cursor/package.nix                   | 4 ++--
 pkgs/by-name/fl/fltk_1_3/package.nix                      | 4 ++--
 pkgs/by-name/fl/fltk_1_4/package.nix                      | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                       | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                       | 4 ++--
 pkgs/by-name/ge/genymotion/package.nix                    | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                     | 4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix              | 4 ++--
 pkgs/by-name/gl/glava/package.nix                         | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                 | 4 ++--
 pkgs/by-name/go/gorilla-bin/package.nix                   | 4 ++--
 pkgs/by-name/gt/gtk2/package.nix                          | 4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                     | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                  | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                      | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                         | 4 ++--
 pkgs/by-name/ja/jaaa/package.nix                          | 4 ++--
 pkgs/by-name/ke/keybinder3/package.nix                    | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                      | 4 ++--
 pkgs/by-name/li/libgdiplus/package.nix                    | 4 ++--
 pkgs/by-name/li/liquidwar/package.nix                     | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                        | 4 ++--
 pkgs/by-name/ma/marvin/package.nix                        | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                | 4 ++--
 pkgs/by-name/me/methane/package.nix                       | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                | 4 ++--
 pkgs/by-name/mo/motif/package.nix                         | 4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix               | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                     | 4 ++--
 pkgs/by-name/oi/oilrush/package.nix                       | 8 ++++----
 pkgs/by-name/ol/olvid/package.nix                         | 4 ++--
 pkgs/by-name/op/open-vm-tools/package.nix                 | 4 ++--
 pkgs/by-name/ox/oxwm/package.nix                          | 4 ++--
 pkgs/by-name/pi/piglit/package.nix                        | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                      | 4 ++--
 pkgs/by-name/pm/pmenu/package.nix                         | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix               | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix              | 4 ++--
 pkgs/by-name/po/postman/linux.nix                         | 4 ++--
 pkgs/by-name/pr/premid/package.nix                        | 4 ++--
 pkgs/by-name/pr/proteus/package.nix                       | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                   | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                  | 4 ++--
 pkgs/by-name/se/segger-ozone/package.nix                  | 4 ++--
 pkgs/by-name/sf/sfml/package.nix                          | 4 ++--
 pkgs/by-name/sf/sfml_2/package.nix                        | 4 ++--
 pkgs/by-name/sh/shod/package.nix                          | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix            | 4 ++--
 pkgs/by-name/sl/slop/package.nix                          | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix               | 4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix                  | 6 +++---
 pkgs/by-name/sp/spice/package.nix                         | 4 ++--
 pkgs/by-name/sp/spideroak/package.nix                     | 4 ++--
 pkgs/by-name/st/stw/package.nix                           | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                         | 4 ++--
 pkgs/by-name/to/tonelib-gfx/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-jam/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-metal/package.nix                 | 4 ++--
 pkgs/by-name/to/tonelib-noisereducer/package.nix          | 4 ++--
 pkgs/by-name/to/tonelib-zoom/package.nix                  | 4 ++--
 pkgs/by-name/to/tor-browser/package.nix                   | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                      | 4 ++--
 pkgs/by-name/un/unigine-heaven/package.nix                | 4 ++--
 pkgs/by-name/un/unigine-valley/package.nix                | 4 ++--
 pkgs/by-name/up/upwork/package.nix                        | 4 ++--
 pkgs/by-name/ut/utox/package.nix                          | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                       | 4 ++--
 pkgs/by-name/we/webex/package.nix                         | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                          | 4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix              | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                          | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                         | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                      | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix            | 4 ++--
 pkgs/development/libraries/ogre/default.nix               | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 8 ++++----
 .../development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 pkgs/development/libraries/vtk/generic.nix                | 4 ++--
 pkgs/development/tools/godot/3/default.nix                | 4 ++--
 pkgs/development/tools/godot/common.nix                   | 4 ++--
 107 files changed, 223 insertions(+), 223 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 874f5ed057b5..09c8b26fb062 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -29,7 +29,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   makeFontsConf,
   makeWrapper,
@@ -109,7 +109,7 @@ let
             freetype
             libxext
             libxi
-            libXrender
+            libxrender
             libXtst
             libx11
 
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index eb935ef4263f..0de3fdfc28e5 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -51,7 +51,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   makeWrapper,
   ncurses5,
@@ -143,7 +143,7 @@ let
             freetype
             libxext
             libxi
-            libXrender
+            libxrender
             libXtst
             libsecret
 
diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
index 756cf7c3437f..7185d196f7c3 100644
--- a/pkgs/applications/editors/eclipse/build-eclipse.nix
+++ b/pkgs/applications/editors/eclipse/build-eclipse.nix
@@ -5,7 +5,7 @@
   freetype,
   fontconfig,
   libx11,
-  libXrender,
+  libxrender,
   zlib,
   jdk,
   glib,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     gtk
     jdk
     libx11
-    libXrender
+    libxrender
     libXtst
     libsecret
     zlib
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
         freetype
         fontconfig
         libx11
-        libXrender
+        libxrender
         zlib
       ]
     } $libCairo
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 42a6f6dba275..957391ff429d 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -7,7 +7,7 @@
   freetype,
   fontconfig,
   libx11,
-  libXrender,
+  libxrender,
   zlib,
   glib,
   gtk3,
@@ -57,7 +57,7 @@ let
       freetype
       fontconfig
       libx11
-      libXrender
+      libxrender
       zlib
       jdk
       glib
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 416aca4a0051..8d3033f017e8 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -17,7 +17,7 @@
   mailspring,
   libx11,
   libice,
-  libXrender,
+  libxrender,
   autoPatchelfHook,
   makeWrapper,
   xkeyboard_config,
@@ -62,7 +62,7 @@ let
       mailspring
       libx11
       libice
-      libXrender
+      libxrender
     ];
 
     installPhase = ''
@@ -119,7 +119,7 @@ buildFHSEnv {
     mailspring
     libx11
     libice
-    libXrender
+    libxrender
     openal
   ];
   runScript = "superposition";
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 8cec528b8037..76722bdeb2e8 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -10,7 +10,7 @@
 
   libxcomposite,
   libxi,
-  libXrender,
+  libxrender,
   libx11,
 
   libxcb,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxi
-    libXrender
+    libxrender
     libproxy
     libxcb
     libxml2_13
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index e3cd25404ff3..5be72222c3d0 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -41,7 +41,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxcb,
   libxshmfence,
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxfixes
       libxi
       libxrandr
-      libXrender
+      libxrender
       libXtst
       nspr
       libxcb
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index be38fc6743cb..8497b26040f8 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -18,7 +18,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXrender,
+  libxrender,
   libxrandr,
   libxi,
   glib,
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     libxcomposite
     libxdamage
     libxext
-    libXrender
+    libxrender
     libxrandr
     libxi
     glib
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index cbcfabac5411..fbde47cb85c3 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -15,7 +15,7 @@
   libxext,
   libxmu,
   libxrandr,
-  libXrender,
+  libxrender,
 
   # For fixing up execution of /bin/ls, which is necessary for
   # product unlocking.
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
     libxext
     libxmu
     libxrandr
-    libXrender
+    libxrender
     (lib.getLib stdenv.cc.cc)
   ];
 
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index b751edb31f24..5ce67c09a684 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -4,7 +4,7 @@
   fetchurl,
   wrapQtAppsHook,
   makeDesktopItem,
-  libXrender,
+  libxrender,
   libxrandr,
   libxcursor,
   libx11,
@@ -27,7 +27,7 @@
 
 let
   libPath = lib.makeLibraryPath [
-    libXrender
+    libxrender
     libxrandr
     libxcursor
     libx11
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ wrapQtAppsHook ];
 
   buildInputs = [
-    libXrender
+    libxrender
     libxrandr
     libxcursor
     libx11
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index d079572be705..760647eb04ff 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -7,7 +7,7 @@
   libx11,
   libXt,
   libxft,
-  libXrender,
+  libxrender,
   libxext,
   ncurses,
   fontconfig,
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     ncurses # required to build the terminfo file
     fontconfig
     freetype
-    libXrender
+    libxrender
     libptytty
   ]
   ++ lib.optionals perlSupport [
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 5458f07262c7..120ab3c2fe9f 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -12,7 +12,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libinput,
   libxcb,
@@ -54,7 +54,7 @@ let
       libxext
       libxi
       libxrandr
-      libXrender
+      libxrender
       libXtst
       libinput
       libxcb
diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
index 7f01ec1d1cb2..65ee991e2b2f 100644
--- a/pkgs/applications/video/vdr/xineliboutput/default.nix
+++ b/pkgs/applications/video/vdr/xineliboutput/default.nix
@@ -12,7 +12,7 @@
   libGLU,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   libxrandr,
   ffmpeg,
   avahi,
@@ -73,7 +73,7 @@ let
       libvdpau
       libxext
       libxrandr
-      libXrender
+      libxrender
       libx11
       vdr
       xine-lib
diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index af755318ab89..0830c3ca4986 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -5,7 +5,7 @@
   libx11,
   libxext,
   libxrandr,
-  libXrender,
+  libxrender,
   xorgproto,
   patches ? [ ],
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxrandr
-    libXrender
+    libxrender
     xorgproto
   ];
 
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 86764f27de21..27b16a398887 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   libpulseaudio,
   zlib,
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
     libpulseaudio
     zlib
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index d64b9787f940..f8110e3b1cb8 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   writableTmpDirAsHomeHook,
 }:
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
   ];
 
diff --git a/pkgs/by-name/al/alock/package.nix b/pkgs/by-name/al/alock/package.nix
index a145bb73001c..e7c8f1c004ba 100644
--- a/pkgs/by-name/al/alock/package.nix
+++ b/pkgs/by-name/al/alock/package.nix
@@ -8,7 +8,7 @@
   libx11,
   pam,
   libgcrypt,
-  libXrender,
+  libxrender,
   imlib2,
 }:
 
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     pam
     libgcrypt
-    libXrender
+    libxrender
     imlib2
   ];
 
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index d99e64d436ec..1fa0122750f6 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -7,7 +7,7 @@
   libXxf86vm,
   libxrandr,
   libxinerama,
-  libXrender,
+  libxrender,
   libxext,
   libtiff,
   libjpeg,
@@ -141,7 +141,7 @@ stdenv.mkDerivation rec {
     libxrandr
     libxinerama
     libxext
-    libXrender
+    libxrender
     libXScrnSaver
     libxdmcp
     libxau
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 5934a3692782..05318f6da2e8 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -31,7 +31,7 @@
   libx11,
   libxext,
   libxi,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libdecor,
   libepoxy,
@@ -283,7 +283,7 @@ stdenv'.mkDerivation (finalAttrs: {
         libx11
         libxext
         libxi
-        libXrender
+        libxrender
         libXxf86vm
         openal
         openxr-loader
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 607871558764..265a5d4e9860 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -30,7 +30,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libdrm,
   libkrb5,
@@ -121,7 +121,7 @@ let
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libxshmfence
     libXtst
     libuuid
diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 66319571eb38..163a15c9bfca 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -16,7 +16,7 @@
   zlib,
   x11Support ? !stdenv.hostPlatform.isDarwin || true,
   libxext,
-  libXrender,
+  libxrender,
   gobjectSupport ? true,
   glib,
   xcbSupport ? x11Support,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (
     ]
     ++ optionals x11Support [
       libxext
-      libXrender
+      libxrender
     ]
     ++ optionals xcbSupport [ libxcb ]
     ++ optional gobjectSupport glib; # TODO: maybe liblzo but what would it be for here?
diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 52b100884300..912859780604 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -15,7 +15,7 @@
   gtk3,
   hidapi,
   imgui,
-  libXrender,
+  libxrender,
   libpng,
   libusb1,
   libzip,
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libusb1
     libzip
-    libXrender
+    libxrender
     pugixml
     rapidjson
     vulkan-headers
diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index ff35737c75f7..b9a6450a7c5c 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -10,7 +10,7 @@
   freetype,
   fontconfig,
   alsa-lib,
-  libXrender,
+  libxrender,
   libxinerama,
   nix-update-script,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fontconfig
     alsa-lib
-    libXrender
+    libxrender
     libxinerama
   ];
 
diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index afb07bf88757..8b7123b29815 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXrender,
+  libxrender,
   meson,
   ninja,
   pkg-config,
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     libx11
     libxcursor
     libxext
-    libXrender
+    libxrender
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index dbfa0c78f8b3..d698bf870a5d 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -8,7 +8,7 @@
   jdk17,
   lib,
   libx11,
-  libXrender,
+  libxrender,
   libXtst,
   makeDesktopItem,
   makeWrapper,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
         freetype
         fontconfig
         libx11
-        libXrender
+        libxrender
         zlib
       ]
     } $libCairo
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     gtk3
     jdk
     libx11
-    libXrender
+    libxrender
     libXtst
     zlib
     shared-mime-info
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 7268f19e7c14..7b44477fe01d 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -29,7 +29,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libappindicator-gtk3,
   libcxx,
@@ -104,7 +104,7 @@ let
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libappindicator-gtk3
     libcxx
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index f1c899c3b66e..9a989cdd0945 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxdamage,
-  libXrender,
+  libxrender,
   libxcomposite,
   libxext,
   installShellFiles,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxdamage
-    libXrender
+    libxrender
     libxcomposite
     libxext
   ];
diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
index 8e536db065aa..41762add1ce7 100644
--- a/pkgs/by-name/fl/fltk_1_3/package.nix
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -15,7 +15,7 @@
   libxfixes,
   libxcursor,
   libxft,
-  libXrender,
+  libxrender,
 
   withGL ? true,
   libGL,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxcursor
     libxft
-    libXrender
+    libxrender
   ]
   ++ lib.optionals withCairo [
     cairo
diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
index 12d78c9d0324..e338af205131 100644
--- a/pkgs/by-name/fl/fltk_1_4/package.nix
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -15,7 +15,7 @@
   libxfixes,
   libxcursor,
   libxft,
-  libXrender,
+  libxrender,
 
   withGL ? true,
   libGL,
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxcursor
     libxft
-    libXrender
+    libxrender
   ]
   ++ lib.optionals withWayland [
     wayland
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index d4c8c00b6257..248be04fd1d0 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -9,7 +9,7 @@
   libxft,
   libxpm,
   libxrandr,
-  libXrender,
+  libxrender,
   xorgproto,
   libxinerama,
   imlib2,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libxft
     libxpm
     libxrandr
-    libXrender
+    libxrender
     xorgproto
     libxinerama
     imlib2
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 8eb4efaf2b8e..ad0fa032be6d 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -27,7 +27,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libXv,
   libxkbcommon,
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libXv
     libjpeg_turbo
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 53247915b792..97b751b4e336 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxkbcommon,
   xdg-utils,
-  libXrender,
+  libxrender,
   fontconfig,
   freetype,
   systemd,
@@ -36,7 +36,7 @@ let
     libxi
     libxext
     libGL
-    libXrender
+    libxrender
     fontconfig
     freetype
     systemd
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index c986ca568e08..c07629f72762 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -35,7 +35,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libdrm,
   libgbm,
@@ -135,7 +135,7 @@ let
       fontconfig
       libxcomposite
       libxfixes
-      libXrender
+      libxrender
       gtk3
       libgnome-keyring
       openssl
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index 9352949c04ea..0e3e6ae66d79 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -16,7 +16,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libxkbcommon,
   libgit2,
   libglvnd,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxext
         libxi
         libxrandr
-        libXrender
+        libxrender
         libxkbcommon
         libglvnd
         libuuid
diff --git a/pkgs/by-name/gl/glava/package.nix b/pkgs/by-name/gl/glava/package.nix
index 3aff0af60f45..3c3e1f120c48 100644
--- a/pkgs/by-name/gl/glava/package.nix
+++ b/pkgs/by-name/gl/glava/package.nix
@@ -8,7 +8,7 @@
   libxext,
   python3,
   libxrandr,
-  libXrender,
+  libxrender,
   libpulseaudio,
   libxcomposite,
   enableGlfw ? false,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxrandr
-    libXrender
+    libxrender
     libpulseaudio
     libxcomposite
   ]
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 76de89cec4f0..3840fd91f14a 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -35,7 +35,7 @@
   libxi,
   libxkbcommon,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libxshmfence,
   libXtst,
@@ -145,7 +145,7 @@ let
     libxi
     libxkbcommon
     libxrandr
-    libXrender
+    libxrender
     libXScrnSaver
     libxshmfence
     libXtst
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index a48ee03c0d54..faa7d794f412 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -8,7 +8,7 @@
   libx11,
   freetype,
   fontconfig,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libxext,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
         libx11
         freetype
         fontconfig
-        libXrender
+        libxrender
         libXScrnSaver
         libxext
       ];
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 45fe6d681f14..18db8a17783d 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -18,7 +18,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   pango,
   perl,
   pkg-config,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxi
     libxrandr
-    libXrender
+    libxrender
   ]
   ++ lib.optional xineramaSupport libxinerama
   ++ lib.optional cupsSupport cups
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 2512a77cb8e9..a53d96c0ff3e 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -12,7 +12,7 @@
   libxinerama,
   libxpm,
   libxrandr,
-  libXrender,
+  libxrender,
   pkg-config,
   xorgproto,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxpm
     libxrandr
-    libXrender
+    libxrender
     xorgproto
   ];
 
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 40122ae5884e..202fef89c74c 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxrandr,
   libxft,
-  libXrender,
+  libxrender,
   libxdmcp,
   libxfixes,
   freetype,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxrandr
     libxft
-    libXrender
+    libxrender
     libxdmcp
     libxfixes
     freetype
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index a76e2cf79c3f..6ba65091e776 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -10,7 +10,7 @@
   libice,
   libxext,
   freetype,
-  libXrender,
+  libxrender,
   fontconfig,
   libxft,
   libxinerama,
@@ -42,7 +42,7 @@ let
     libice
     libxext
     freetype
-    libXrender
+    libxrender
     fontconfig
     libxft
     libxinerama
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 84872712659e..cbb521d08860 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -19,7 +19,7 @@
   libxcomposite,
   libxext,
   libxfixes,
-  libXrender,
+  libxrender,
   libx11,
   libXtst,
   libXScrnSaver,
@@ -60,7 +60,7 @@ let
     libxext
     libxfixes
     libxcb
-    libXrender
+    libxrender
     libx11
     libXtst
     libXScrnSaver
diff --git a/pkgs/by-name/ja/jaaa/package.nix b/pkgs/by-name/ja/jaaa/package.nix
index b5ca14493fb0..75f06338142d 100644
--- a/pkgs/by-name/ja/jaaa/package.nix
+++ b/pkgs/by-name/ja/jaaa/package.nix
@@ -7,7 +7,7 @@
   libclxclient,
   libx11,
   libxft,
-  libXrender,
+  libxrender,
   fftwFloat,
   libjack2,
   zita-alsa-pcmi,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libclxclient
     libx11
     libxft
-    libXrender
+    libxrender
     fftwFloat
     libjack2
     zita-alsa-pcmi
diff --git a/pkgs/by-name/ke/keybinder3/package.nix b/pkgs/by-name/ke/keybinder3/package.nix
index 52abac25e287..e115f8c57398 100644
--- a/pkgs/by-name/ke/keybinder3/package.nix
+++ b/pkgs/by-name/ke/keybinder3/package.nix
@@ -13,7 +13,7 @@
   gtk3' ? (if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3),
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   gobject-introspection,
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3'
     libx11
     libxext
-    libXrender
+    libxrender
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index 8d99c2881391..a64a02ddbe1a 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libglvnd,
   zenity,
@@ -33,7 +33,7 @@ let
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libXxf86vm
     libglvnd
   ];
diff --git a/pkgs/by-name/li/libgdiplus/package.nix b/pkgs/by-name/li/libgdiplus/package.nix
index f8b64f9af93a..48f55c136e3c 100644
--- a/pkgs/by-name/li/libgdiplus/package.nix
+++ b/pkgs/by-name/li/libgdiplus/package.nix
@@ -10,7 +10,7 @@
   giflib,
   libjpeg,
   libpng,
-  libXrender,
+  libxrender,
   libexif,
   autoreconfHook,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     giflib
     libjpeg
     libpng
-    libXrender
+    libxrender
     libexif
   ];
 
diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix
index 99bbfd430e3a..db0bb6b939fe 100644
--- a/pkgs/by-name/li/liquidwar/package.nix
+++ b/pkgs/by-name/li/liquidwar/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   xorgproto,
   libx11,
-  libXrender,
+  libxrender,
   gmp,
   libjpeg,
   libpng,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libogg
     libvorbis
     csound
-    libXrender
+    libxrender
     libcaca
     cunit
     libtool
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 4f9b01ce0bfe..f7795d8020d2 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -21,7 +21,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   zlib,
   udev, # for libudev
 }:
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     zlib
     udev
   ];
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index 181f1fee8f28..644bec4a82a4 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -15,7 +15,7 @@
   libx11,
   libxext,
   libXtst,
-  libXrender,
+  libxrender,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXtst
-    libXrender
+    libxrender
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 527ccfd8c466..aea2a41e93c2 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -12,7 +12,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   nix-update-script,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxrandr
-    libXrender
+    libxrender
     libx11
     libxi
     libxfixes
diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index a4e5e4213a5a..052d245f6216 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -15,7 +15,7 @@
   openal,
   quesoglc,
   clanlib,
-  libXrender,
+  libxrender,
   libmikmod,
   alsa-lib,
   nix-update-script,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     openal
     quesoglc
     clanlib
-    libXrender
+    libxrender
     libxinerama
     libmikmod
     alsa-lib
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 612048138d13..cd391bad838c 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -35,7 +35,7 @@
   libxi,
   libxkbcommon,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libxshmfence,
   libXtst,
@@ -132,7 +132,7 @@ let
     libxi
     libxkbcommon
     libxrandr
-    libXrender
+    libxrender
     libXScrnSaver
     libxshmfence
     libXtst
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 83f24d44c90b..bf5a23508ee2 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -9,7 +9,7 @@
   xbitmaps,
   libxext,
   libxft,
-  libXrender,
+  libxrender,
   libxmu,
   libXt,
   expat,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     xbitmaps
     libxext
     libxft
-    libXrender
+    libxrender
     libxmu
     libXt
     expat
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 601d0491bfe9..923f8acddb54 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -23,7 +23,7 @@
   libxcb,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   libXt,
   libXtst,
   libgbm,
@@ -75,7 +75,7 @@ let
       libxcb
       libx11
       libxext
-      libXrender
+      libxrender
       libXt
       libXtst
       libgbm
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index fed3de3603dd..26cfeef71534 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -18,7 +18,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   libpulseaudio,
   perl,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
     libpulseaudio
     perl
diff --git a/pkgs/by-name/oi/oilrush/package.nix b/pkgs/by-name/oi/oilrush/package.nix
index c6ee63f1e205..b7ead76c4a7b 100644
--- a/pkgs/by-name/oi/oilrush/package.nix
+++ b/pkgs/by-name/oi/oilrush/package.nix
@@ -7,7 +7,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   fontconfig,
   freetype,
   openal,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXrender
+        libxrender
         fontconfig
         freetype
       ]
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXrender
+        libxrender
         fontconfig
         freetype
       ]
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXrender
+        libxrender
         fontconfig
         freetype
       ]
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 5f1e93294b6a..8a4efa2ecc1f 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -5,7 +5,7 @@
   zlib,
   libxext,
   libx11,
-  libXrender,
+  libxrender,
   libXtst,
   libxi,
   freetype,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libxext
     libx11
-    libXrender
+    libxrender
     libXtst
     libxi
     freetype
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 73331667244c..8c564f785672 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -20,7 +20,7 @@
   libxext,
   libxinerama,
   libxi,
-  libXrender,
+  libxrender,
   libxrandr,
   libXtst,
   libxcrypt,
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxi
-    libXrender
+    libxrender
     libxrandr
     libXtst
   ];
diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index fb5658815275..9f33f1a1b745 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxft,
-  libXrender,
+  libxrender,
   freetype,
   fontconfig,
   versionCheckHook,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXrender
+    libxrender
     freetype
     fontconfig
   ];
diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
index 9ed60149e094..a761cf3c950a 100644
--- a/pkgs/by-name/pi/piglit/package.nix
+++ b/pkgs/by-name/pi/piglit/package.nix
@@ -21,7 +21,7 @@
   wayland-scanner,
   libxau,
   libx11,
-  libXrender,
+  libxrender,
   libxcb,
   libxkbcommon,
   mesa,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     libglvnd
     libxau
     libx11
-    libXrender
+    libxrender
     libxcb
     libxkbcommon
     (python3.withPackages (
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index b15e0f0c1985..e1881da9b61f 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrender,
+  libxrender,
   libxrandr,
   libxdmcp,
   libXtst,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrender
+    libxrender
     libxrandr
     libxdmcp
     libXtst
diff --git a/pkgs/by-name/pm/pmenu/package.nix b/pkgs/by-name/pm/pmenu/package.nix
index 34cd6610f7db..ae99c1069430 100644
--- a/pkgs/by-name/pm/pmenu/package.nix
+++ b/pkgs/by-name/pm/pmenu/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXrender,
+  libxrender,
   conf ? null,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libxinerama
-    libXrender
+    libxrender
   ];
 
   postPatch =
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index e4385840c688..d1ca910593f9 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -23,7 +23,7 @@
   libxcomposite,
   libxext,
   libxfixes,
-  libXrender,
+  libxrender,
   libXtst,
   libXScrnSaver,
   nss,
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxext
     libxfixes
-    libXrender
+    libxrender
     libXtst
     libXScrnSaver
     nss
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index a447e009ecb4..29e2ee18d9b9 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -27,7 +27,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libnghttp2,
   libudev0-shim,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libxcb
     nspr
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 246640604bf6..2097d80aca69 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -25,7 +25,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libXtst,
   libdrm,
@@ -133,7 +133,7 @@ stdenv.mkDerivation {
           libxfixes
           libxi
           libxrandr
-          libXrender
+          libxrender
           libXScrnSaver
           libxkbcommon
           libXtst
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 3b51af160d22..b99a16486921 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -33,7 +33,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxcb,
   libxshmfence,
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     nspr
     nss
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index eff684124753..2e772294e5c9 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 70ce21eb480a..d1878e1e7e24 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -21,7 +21,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libdrm,
   libpulseaudio,
@@ -66,7 +66,7 @@ let
     stdenv.cc.cc
     libXScrnSaver
     libxcursor
-    libXrender
+    libxrender
     libXtst
     libpulseaudio
     udev
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 880c8159b101..6187c38a149d 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -18,7 +18,7 @@
   libxext,
   libxft,
   fontconfig,
-  libXrender,
+  libxrender,
   libxfixes,
   libx11,
   libxi,
@@ -46,7 +46,7 @@ let
     libxext
     libxft
     fontconfig
-    libXrender
+    libxrender
     libxfixes
     libx11
     libxi
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index d1fe5aaed595..915985444cbe 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxfixes,
   libxrandr,
-  libXrender,
+  libxrender,
   makeDesktopItem,
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxfixes
     libxrandr
-    libXrender
+    libxrender
     (lib.getLib stdenv.cc.cc)
   ];
 
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 995c3ae51841..75172272f475 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxcursor,
   libxrandr,
-  libXrender,
+  libxrender,
   libxcb-image,
 }:
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxcursor
     libxrandr
-    libXrender
+    libxrender
     libxcb-image
   ];
 
diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
index ad80fd61ef70..d03771f27d6a 100644
--- a/pkgs/by-name/sf/sfml_2/package.nix
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcursor,
   libxrandr,
-  libXrender,
+  libxrender,
   libxcb-image,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxrandr
-    libXrender
+    libxrender
     libxcb-image
   ];
 
diff --git a/pkgs/by-name/sh/shod/package.nix b/pkgs/by-name/sh/shod/package.nix
index 22cebfc94b21..e7b28d09d428 100644
--- a/pkgs/by-name/sh/shod/package.nix
+++ b/pkgs/by-name/sh/shod/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxpm,
   libxrandr,
-  libXrender,
+  libxrender,
   conf ? null,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxpm
     libxrandr
-    libXrender
+    libxrender
   ];
 
   postPatch =
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 19de13aed8e3..dc95f809ba98 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -32,7 +32,7 @@
   libxcomposite,
   libxext,
   libxfixes,
-  libXrender,
+  libxrender,
   libXtst,
   libXScrnSaver,
   nss,
@@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libappindicator-gtk3
     libpulseaudio
diff --git a/pkgs/by-name/sl/slop/package.nix b/pkgs/by-name/sl/slop/package.nix
index e179a2754be2..57cee507cef3 100644
--- a/pkgs/by-name/sl/slop/package.nix
+++ b/pkgs/by-name/sl/slop/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   icu74,
   libsm,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxext
-    libXrender
+    libxrender
     icu74
     libsm
   ];
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 701c51e1a471..f11e88fb6d35 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -28,7 +28,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxcb,
   libxshmfence,
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     nspr
     nss
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 218d54fc5499..811ad6492efd 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -15,7 +15,7 @@
   libice,
   libxi,
   libXt,
-  libXrender,
+  libxrender,
   libXxf86vm,
   openscenegraph,
   expat,
@@ -55,7 +55,7 @@ let
     libice
     libxi
     libXt
-    libXrender
+    libxrender
     libXxf86vm
     openscenegraph
     expat
@@ -144,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libxi
     libXt
-    libXrender
+    libxrender
     libXxf86vm
     zlib
     bash
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 9d9bec7824d5..48b778eaaf7e 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -11,7 +11,7 @@
   libxrandr,
   libxfixes,
   libxext,
-  libXrender,
+  libxrender,
   libxinerama,
   libjpeg,
   zlib,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libcacard
     libjpeg
     libopus
diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 3d6dfcfb4011..3b1a1ae00413 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -11,7 +11,7 @@
   libsm,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   zlib,
 }:
 
@@ -26,7 +26,7 @@ let
     libsm
     libx11
     libxext
-    libXrender
+    libxrender
     zlib
   ];
 
diff --git a/pkgs/by-name/st/stw/package.nix b/pkgs/by-name/st/stw/package.nix
index ea57845430c2..ace62888fa4e 100644
--- a/pkgs/by-name/st/stw/package.nix
+++ b/pkgs/by-name/st/stw/package.nix
@@ -5,7 +5,7 @@
   libx11,
   fontconfig,
   libxft,
-  libXrender,
+  libxrender,
 }:
 
 stdenv.mkDerivation {
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     libx11
     fontconfig
     libxft
-    libXrender
+    libxrender
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 65e47b332c39..448b92660f53 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -12,7 +12,7 @@
   imlib2,
   gtk3,
   libxinerama,
-  libXrender,
+  libxrender,
   libxcomposite,
   libxdamage,
   libx11,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     imlib2
     gtk3
     libxinerama
-    libXrender
+    libxrender
     libxcomposite
     libxdamage
     libx11
diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index 08672ba4982f..75034309006b 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-jam/package.nix b/pkgs/by-name/to/tonelib-jam/package.nix
index efb84425eef4..5aad3d79c0f8 100644
--- a/pkgs/by-name/to/tonelib-jam/package.nix
+++ b/pkgs/by-name/to/tonelib-jam/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-metal/package.nix b/pkgs/by-name/to/tonelib-metal/package.nix
index 67b825d2a4dd..f61ec3a94142 100644
--- a/pkgs/by-name/to/tonelib-metal/package.nix
+++ b/pkgs/by-name/to/tonelib-metal/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
index 3b94e3af767d..2cf2a2ec67d7 100644
--- a/pkgs/by-name/to/tonelib-noisereducer/package.nix
+++ b/pkgs/by-name/to/tonelib-noisereducer/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index 8e15c1ce2d15..0779842bc772 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 4a9368371d06..b578aac8f2a8 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -23,7 +23,7 @@
   libxcb,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   libXt,
   libXtst,
   libgbm,
@@ -80,7 +80,7 @@ let
       libxcb
       libx11
       libxext
-      libXrender
+      libxrender
       libXt
       libXtst
       libgbm
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 8fa1c69a8f6e..3e92b98e9c9e 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libglvnd,
   zenity,
@@ -34,7 +34,7 @@ let
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libXxf86vm
     libglvnd
   ];
diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 02f1845c938a..f423f9a7455c 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -8,7 +8,7 @@
   libxrandr,
   freetype,
   fontconfig,
-  libXrender,
+  libxrender,
   libxinerama,
   autoPatchelfHook,
   libglvnd,
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
     libxrandr
     freetype
     fontconfig
-    libXrender
+    libxrender
     libxinerama
   ];
 
diff --git a/pkgs/by-name/un/unigine-valley/package.nix b/pkgs/by-name/un/unigine-valley/package.nix
index 34cf3e94bd07..ceee9a8a9341 100644
--- a/pkgs/by-name/un/unigine-valley/package.nix
+++ b/pkgs/by-name/un/unigine-valley/package.nix
@@ -17,7 +17,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   openal,
 }:
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     libxext
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
     openal
   ];
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 07527c5f1f89..7a4140f47754 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -32,7 +32,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libXtst,
   libgbm,
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXScrnSaver
     libXtst
     libgbm
diff --git a/pkgs/by-name/ut/utox/package.nix b/pkgs/by-name/ut/utox/package.nix
index e4398b9afdaf..cd3b190fc216 100644
--- a/pkgs/by-name/ut/utox/package.nix
+++ b/pkgs/by-name/ut/utox/package.nix
@@ -13,7 +13,7 @@
   openal,
   freetype,
   libv4l,
-  libXrender,
+  libxrender,
   fontconfig,
   libxext,
   libxft,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     openal
     freetype
     libv4l
-    libXrender
+    libxrender
     fontconfig
     libxext
     libxft
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index f03e611882ea..5cfbab3dcdd3 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -30,7 +30,7 @@
   freetype,
   fontconfig,
   libxft,
-  libXrender,
+  libxrender,
   libxcb,
   expat,
   libuuid,
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
     qt6.qtwayland
     freetype
     fontconfig
-    libXrender
+    libxrender
     libuuid
     expat
     glib
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 58f84f68f5b3..40e4723b9a59 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -41,7 +41,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxshmfence,
   libxcb-util,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libxshmfence
     libxcb-util
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index 1735cf3fea31..bd43465c19a9 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libixp,
   pkg-config,
   txt2tags,
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libxft
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libixp
     txt2tags
     which
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index ba9a654b97c7..306e44f8765c 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -9,7 +9,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   ncurses,
   pixman,
   pkg-config,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     ncurses
     udev
     util-macros
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index ac618e9c3ea7..6a2bfa3c2af7 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   freetype,
-  libXrender,
+  libxrender,
   libxft,
   xorgproto,
   xinput,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     freetype
-    libXrender
+    libxrender
     libxft
     libxext
     libXtst
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index a68c74c43b9d..b592810c2ad0 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -19,7 +19,7 @@
   libxcomposite,
   libxcursor,
   libxi,
-  libXrender,
+  libxrender,
   libXtst,
   libXxf86vm,
   util-linux,
@@ -79,7 +79,7 @@ stdenvNoCC.mkDerivation rec {
     libxcomposite
     libxcursor
     libxi
-    libXrender
+    libxrender
     libXtst
     libXxf86vm
     util-linux
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 861e6195f10f..8f50575de852 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -20,7 +20,7 @@
   libxfont_2,
   libxmu,
   libxpm,
-  libXrender,
+  libxrender,
   libXres,
   libXt,
   libdrm,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     libxfont_2
     libxmu
     libxpm
-    libXrender
+    libxrender
     libXres
     libXt
     libdrm
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 05a0568cd13d..663bb16a55c5 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -16,7 +16,7 @@
   libxrandr,
   libxi,
   libxcursor,
-  libXrender,
+  libxrender,
   libx11,
   libxext,
   libxkbcommon,
@@ -140,7 +140,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libxrandr
         libxi
         libxcursor
-        libXrender
+        libxrender
         libx11
         libxext
         libxkbcommon
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 0a89a16c6efb..a0246058b2d2 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -32,7 +32,7 @@
   libx11,
   libice,
   libxext,
-  libXrender,
+  libxrender,
   libXtst,
   libXt,
   libxi,
@@ -279,7 +279,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libice
     libxext
-    libXrender
+    libxrender
     libXtst
     libXt
     libxi
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index faf928103194..0e4ebe0be5e7 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -22,7 +22,7 @@
   libxaw,
   libxmu,
   libxrandr,
-  libXrender,
+  libxrender,
   libXt,
   libXxf86vm,
   xorgproto,
@@ -90,7 +90,7 @@ let
         libxaw
         libxmu
         libxrandr
-        libXrender
+        libxrender
         libXt
         libXxf86vm
         xorgproto
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 57b24a997137..5e39b035877e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -31,7 +31,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrender,
+  libxrender,
   libjpeg,
   libpng,
   libxcb,
@@ -128,7 +128,7 @@ stdenv.mkDerivation (
           libxcomposite
           libxext
           libxi
-          libXrender
+          libxrender
           libxcb
           libxkbcommon
           libxcb-util
@@ -467,9 +467,9 @@ stdenv.mkDerivation (
             "-I"
             "${libxext.out}/include"
             "-L"
-            "${libXrender.out}/lib"
+            "${libxrender.out}/lib"
             "-I"
-            "${libXrender.out}/include"
+            "${libxrender.out}/include"
 
             "-${lib.optionalString (cups == null) "no-"}cups"
             "-dbus-linked"
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 758e8a2f5c5e..400d503240fc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -45,7 +45,7 @@
   libxcomposite,
   libxext,
   libxi,
-  libXrender,
+  libxrender,
   libjpeg,
   libpng,
   libxcb,
@@ -150,7 +150,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxext
     libxi
-    libXrender
+    libxrender
     libxcb
     libxkbcommon
     libxcb-util
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index d5f01dbb6cd2..09df550969a4 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -76,7 +76,7 @@
   fontconfig,
   libx11,
   libxfixes,
-  libXrender,
+  libxrender,
   libxcursor,
   gl2ps,
   libGL,
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxfixes
-    libXrender
+    libxrender
     libxcursor
   ]
   ++ lib.optional withQt6 qt6.qttools
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 1c0ff450f7cf..51679e85e8da 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   makeWrapper,
   openssl,
   pkg-config,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (self: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     openssl
     udev
     yasm
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 06ef1e62adf7..4c712a6feab1 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -37,7 +37,7 @@
   libxinerama,
   libxkbcommon,
   libxrandr,
-  libXrender,
+  libxrender,
   makeWrapper,
   mbedtls,
   miniupnpc,
@@ -594,7 +594,7 @@ let
             libxi
             libxinerama
             libxrandr
-            libXrender
+            libxrender
           ]
           ++ lib.optionals withWayland [
             libdecor
