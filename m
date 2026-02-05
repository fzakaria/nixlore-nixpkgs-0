From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] various: rename references from libXfixes to libxfixes
Date: Thu, 05 Feb 2026 21:16:04 +0000
Message-ID: <487427.patch.543572a942df@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/543572a942df08c29433466ca9a552c00219901a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/misc/parsec/bin.nix                       | 4 ++--
 .../networking/instant-messengers/discord/linux.nix         | 4 ++--
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/simplescreenrecorder/default.nix    | 4 ++--
 pkgs/applications/virtualization/virtualbox/default.nix     | 4 ++--
 pkgs/by-name/_1/_1password-gui/linux.nix                    | 4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix                 | 4 ++--
 pkgs/by-name/ap/apotris/package.nix                         | 4 ++--
 pkgs/by-name/ar/arcan/package.nix                           | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/cl/clipnotify/package.nix                      | 4 ++--
 pkgs/by-name/cl/clutter/package.nix                         | 4 ++--
 pkgs/by-name/co/copyq/package.nix                           | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                          | 4 ++--
 pkgs/by-name/fl/fltk_1_3/package.nix                        | 4 ++--
 pkgs/by-name/fl/fltk_1_4/package.nix                        | 4 ++--
 pkgs/by-name/fo/fox_1_6/package.nix                         | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/go/gotraceui/package.nix                       | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix             | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                    | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                          | 4 ++--
 pkgs/by-name/ma/maim/package.nix                            | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                  | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                        | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                       | 4 ++--
 pkgs/by-name/op/openboard/package.nix                       | 4 ++--
 pkgs/by-name/pl/plank/package.nix                           | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 4 ++--
 pkgs/by-name/ra/radiance-vj/package.nix                     | 6 +++---
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sc/sc-controller/package.nix                   | 4 ++--
 pkgs/by-name/sc/scrot/package.nix                           | 4 ++--
 pkgs/by-name/sd/sdl3/package.nix                            | 4 ++--
 pkgs/by-name/se/segger-ozone/package.nix                    | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 4 ++--
 pkgs/by-name/sp/spice-vdagent/package.nix                   | 4 ++--
 pkgs/by-name/sp/spice/package.nix                           | 4 ++--
 pkgs/by-name/ta/tana/package.nix                            | 4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix                      | 4 ++--
 pkgs/by-name/to/todesk/package.nix                          | 4 ++--
 pkgs/by-name/un/unclutter-xfixes/package.nix                | 4 ++--
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/wa/waveterm/package.nix                        | 4 ++--
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix       | 4 ++--
 pkgs/by-name/xb/xbanish/package.nix                         | 4 ++--
 pkgs/by-name/xf/xfce4-screenshooter/package.nix             | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                           | 4 ++--
 pkgs/by-name/xp/xpointerbarrier/package.nix                 | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/development/libraries/allegro/5.nix                    | 4 ++--
 pkgs/development/libraries/libva/1.nix                      | 4 ++--
 pkgs/development/libraries/libva/default.nix                | 4 ++--
 pkgs/development/libraries/libva/utils.nix                  | 4 ++--
 pkgs/development/libraries/vtk/generic.nix                  | 4 ++--
 pkgs/development/tools/godot/3/default.nix                  | 4 ++--
 pkgs/development/tools/godot/common.nix                     | 4 ++--
 pkgs/development/web/playwright/chromium-headless-shell.nix | 4 ++--
 75 files changed, 151 insertions(+), 151 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index cbd76d39e1c1..36cffc544868 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -48,7 +48,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -182,7 +182,7 @@ let
             libxcomposite
             libxcursor
             libxdamage
-            libXfixes
+            libxfixes
             libGL
             libdrm
             libpng
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index 982d2e0764e2..8ff5df10ebd1 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libXi,
   libXrandr,
-  libXfixes,
+  libxfixes,
   libpulseaudio,
   libva,
   ffmpeg_7,
@@ -62,7 +62,7 @@ stdenvNoCC.mkDerivation {
     libxcursor
     libXi
     libXrandr
-    libXfixes
+    libxfixes
     vulkan-loader
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index f8b86a985762..a692c232e595 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -38,7 +38,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcursor
       libxdamage
       libxext
-      libXfixes
+      libxfixes
       libXi
       libXrandr
       libXrender
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 78ecbd3848aa..6b773f1a9124 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -14,7 +14,7 @@
   libxdamage,
   libXtst,
   libsm,
-  libXfixes,
+  libxfixes,
   coreutils,
   wrapQtAppsHook,
   icu63,
@@ -132,7 +132,7 @@ stdenv.mkDerivation rec {
         libxdamage
         libXtst
         libsm
-        libXfixes
+        libxfixes
         dbus
         icu63
       ]
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 7c087892673c..70ceea4088c6 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -100,7 +100,7 @@
   libXinerama,
   libXrandr,
   libXtst,
-  libXfixes,
+  libxfixes,
   xdpyinfo,
   libxdmcp,
   dbusSupport ? true,
@@ -359,7 +359,7 @@ stdenv.mkDerivation (
       libXinerama
       libXrandr.dev
       libXtst
-      libXfixes
+      libxfixes
     ]
     ++ lib.optional dbusSupport dbus
     ++ lib.optional joystickSupport cwiid
diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index 9253f6b37ba1..dc812841c1bd 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -9,7 +9,7 @@
   libxext,
   libXinerama,
   qtx11extras,
-  libXfixes,
+  libxfixes,
   libGLU,
   libGL,
   pkg-config,
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libjack2
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXinerama
     libGLU
     libGL
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 0947551a9a7b..0cc68f1bbb96 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -14,7 +14,7 @@
   xorgproto,
   libxext,
   libxcursor,
-  libXfixes,
+  libxfixes,
   libXmu,
   SDL2,
   libcap,
@@ -208,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
       s@"libdbus-1\.so\.3"@"${dbus.lib}/lib/libdbus-1.so.3"@g'
 
     grep 'libXfixes\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
-      s@"libXfixes\.so\.3"@"${libXfixes.out}/lib/libXfixes.so.3"@g'
+      s@"libXfixes\.so\.3"@"${libxfixes.out}/lib/libXfixes.so.3"@g'
 
     grep 'libasound\.so\.2'     src include -rI --files-with-match | xargs sed -i -e '
       s@"libasound\.so\.2"@"${alsa-lib.out}/lib/libasound.so.2"@g'
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index 41edeba5a869..919c5b50c172 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -22,7 +22,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libdrm,
   libxcb,
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
           libxcomposite
           libxdamage
           libxext
-          libXfixes
+          libxfixes
           libXrandr
           libdrm
           libxcb
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index c6a09f56f360..78e88184713b 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 7da71c2e3aca..a35e02ea26da 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -17,7 +17,7 @@
   libopenmpt,
   libXrandr,
   libxext,
-  libXfixes,
+  libxfixes,
   libxcursor,
   libXi,
   libXScrnSaver,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     libXrandr
     libxext
-    libXfixes
+    libxfixes
     libxcursor
     libXi
     libXScrnSaver
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 915054748f72..3425e72ab31a 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -17,7 +17,7 @@
   libxau,
   libxcomposite,
   libxdmcp,
-  libXfixes,
+  libxfixes,
   libdrm,
   libffi,
   libjpeg,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxcomposite
     libxdmcp
-    libXfixes
+    libxfixes
     libdrm
     libffi
     libjpeg
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index afa613a450e2..8d8285a3c745 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -27,7 +27,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -118,7 +118,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/cl/clipnotify/package.nix b/pkgs/by-name/cl/clipnotify/package.nix
index fc837c1f224a..33f9bfbc8943 100644
--- a/pkgs/by-name/cl/clipnotify/package.nix
+++ b/pkgs/by-name/cl/clipnotify/package.nix
@@ -1,6 +1,6 @@
 {
   libx11,
-  libXfixes,
+  libxfixes,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXfixes
+    libxfixes
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index d1ec6082a63a..1fd2f097132c 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libxdamage,
   libxcomposite,
   libXi,
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     libGL
     libGLU
     libxext
-    libXfixes
+    libxfixes
     libxdamage
     libxcomposite
     libXi
diff --git a/pkgs/by-name/co/copyq/package.nix b/pkgs/by-name/co/copyq/package.nix
index b1b3e65f8d63..bc5ba1043de7 100644
--- a/pkgs/by-name/co/copyq/package.nix
+++ b/pkgs/by-name/co/copyq/package.nix
@@ -6,7 +6,7 @@
   cmake,
   ninja,
   qt6,
-  libXfixes,
+  libxfixes,
   libXtst,
   wayland,
   pkg-config,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     qt6.qtsvg
     qt6.qttools
     qt6.qtdeclarative
-    libXfixes
+    libxfixes
     libXtst
     qt6.qtwayland
     wayland
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index fc7239e4378b..43fc3be91b82 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -9,7 +9,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXft,
   libXinerama,
   libXrandr,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXft
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 3aa053973db2..a449ca2f7cc8 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -26,7 +26,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -101,7 +101,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
index d1f987b05e94..2ee1a42b4daa 100644
--- a/pkgs/by-name/fl/fltk_1_3/package.nix
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxext,
   libXinerama,
-  libXfixes,
+  libxfixes,
   libxcursor,
   libXft,
   libXrender,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXinerama
-    libXfixes
+    libxfixes
     libxcursor
     libXft
     libXrender
diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
index 4ffa378b35f0..b6447987e793 100644
--- a/pkgs/by-name/fl/fltk_1_4/package.nix
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxext,
   libXinerama,
-  libXfixes,
+  libxfixes,
   libxcursor,
   libXft,
   libXrender,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXinerama
-    libXfixes
+    libxfixes
     libxcursor
     libXft
     libXrender
diff --git a/pkgs/by-name/fo/fox_1_6/package.nix b/pkgs/by-name/fo/fox_1_6/package.nix
index 5685f05a1eee..c923687aa988 100644
--- a/pkgs/by-name/fo/fox_1_6/package.nix
+++ b/pkgs/by-name/fo/fox_1_6/package.nix
@@ -13,7 +13,7 @@
   libGL,
   libxext,
   libXft,
-  libXfixes,
+  libxfixes,
   mesa,
   xinput,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libXft
     libGLU
     libGL
-    libXfixes
+    libxfixes
     xinput
   ];
 
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 92b92c9bb953..db6e953e4c7a 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -32,7 +32,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -134,7 +134,7 @@ let
       freetype
       fontconfig
       libxcomposite
-      libXfixes
+      libxfixes
       libXrender
       gtk3
       libgnome-keyring
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 565c5e6eb764..76ff3d5ff276 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -31,7 +31,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libxkbcommon,
   libXrandr,
@@ -141,7 +141,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/go/gotraceui/package.nix b/pkgs/by-name/go/gotraceui/package.nix
index 0143db6b9d49..10571d3ea43f 100644
--- a/pkgs/by-name/go/gotraceui/package.nix
+++ b/pkgs/by-name/go/gotraceui/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcb,
   libxcursor,
-  libXfixes,
+  libxfixes,
   libxkbcommon,
   vulkan-headers,
   wayland,
@@ -45,7 +45,7 @@ buildGoModule rec {
     libx11
     libxcb
     libxcursor
-    libXfixes
+    libxfixes
     libGL
   ];
 
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index aa079d0f66d9..e94b91ec3a60 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -21,7 +21,7 @@
   libxdamage,
   libXi,
   libXrandr,
-  libXfixes,
+  libxfixes,
   wrapperDir ? "/run/wrappers/bin",
   gitUpdater,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libXi
     libXrandr
-    libXfixes
+    libxfixes
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index dddfe645eead..f9a5bc68cf6b 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -12,7 +12,7 @@
   libXft,
   libXrender,
   libxdmcp,
-  libXfixes,
+  libxfixes,
   freetype,
   asciidoc,
   xdotool,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libXrender
     libxdmcp
-    libXfixes
+    libxfixes
     freetype
   ];
 
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 006f63b4d803..7097499181d4 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -16,7 +16,7 @@
   libXinerama,
   libxcursor,
   cairo,
-  libXfixes,
+  libxfixes,
   libXScrnSaver,
   libnotify,
   glib,
@@ -52,7 +52,7 @@ let
     gtk3
     libappindicator-gtk3
     curl
-    libXfixes
+    libxfixes
     libXScrnSaver
     libxcursor
     cairo
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 1e09c94dbec8..cb82cb1aefa8 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -18,7 +18,7 @@
   libXrandr,
   libxcomposite,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrender,
   libx11,
   libXtst,
@@ -58,7 +58,7 @@ let
     libXrandr
     libxcomposite
     libxext
-    libXfixes
+    libxfixes
     libxcb
     libXrender
     libx11
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 085412a2b59f..2aeb4bcbf03d 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -21,7 +21,7 @@
   libxdamage,
   libxdmcp,
   libxext,
-  libXfixes,
+  libxfixes,
   libXft,
   libXinerama,
   libXpm,
@@ -78,7 +78,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxdmcp
     libxext
-    libXfixes
+    libxfixes
     libXft
     libXinerama
     libXpm
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index a1748f58acdc..05ce5a522b13 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 7dc498b681b4..89ab5877d4aa 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -13,7 +13,7 @@
   glm,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libxcomposite,
   slop,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     glm
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXrandr
     libxcomposite
     slop
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 99ef05526b6d..829ada2140fd 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrender
     libx11
     libXi
-    libXfixes
+    libxfixes
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index f3bca9cdb446..13c98060bd6d 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -31,7 +31,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libxkbcommon,
   libXrandr,
@@ -128,7 +128,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index a591fb01a421..f6d7481f8355 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   xkeyboard_config,
   libxkbcommon,
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     xkeyboard_config
     libxkbcommon
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index df14bc66f058..dc5ce8f95ddf 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXtst,
   libxkbfile,
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXtst
     libxkbfile
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index 0fb2f3066661..37de57f60459 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index da3ff4901404..7af17060a913 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -23,7 +23,7 @@
   fdk_aac,
   libass,
   libxext,
-  libXfixes,
+  libxfixes,
 }:
 
 let
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     libass
     quazip
     libxext
-    libXfixes
+    libxfixes
   ];
 
   meta = {
diff --git a/pkgs/by-name/pl/plank/package.nix b/pkgs/by-name/pl/plank/package.nix
index ed658ab1e84f..f3eb76d716a1 100644
--- a/pkgs/by-name/pl/plank/package.nix
+++ b/pkgs/by-name/pl/plank/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   libwnck,
   libx11,
-  libXfixes,
+  libxfixes,
   libXi,
   pango,
   gettext,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     dconf
     gtk3
     libx11
-    libXfixes
+    libxfixes
     libXi
     libdbusmenu-gtk3
     libgee
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 240abcba1211..a72d03cf1eea 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -22,7 +22,7 @@
   libXrandr,
   libxcomposite,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrender,
   libXtst,
   libXScrnSaver,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libxcomposite
     libxext
-    libXfixes
+    libxfixes
     libXrender
     libXtst
     libXScrnSaver
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index b00a71786e2b..6a28a45d9310 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 1347a0d055c2..8ca7c81c5a43 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -22,7 +22,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -130,7 +130,7 @@ stdenv.mkDerivation {
           libxcursor
           libxdamage
           libxext
-          libXfixes
+          libxfixes
           libXi
           libXrandr
           libXrender
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 5a15b2f08b0b..cff2d302b84a 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -30,7 +30,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ra/radiance-vj/package.nix b/pkgs/by-name/ra/radiance-vj/package.nix
index cf0bd5c871db..5e3b0b4ac2c2 100644
--- a/pkgs/by-name/ra/radiance-vj/package.nix
+++ b/pkgs/by-name/ra/radiance-vj/package.nix
@@ -15,7 +15,7 @@
   libXrandr,
   libXinerama,
   libXpresent,
-  libXfixes,
+  libxfixes,
   libxext,
   libxcb,
   yt-dlp,
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage rec {
     libXrandr
     libXinerama
     libXpresent
-    libXfixes
+    libxfixes
     libxext
     libxcb
   ];
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
           libXrandr
           libXinerama
           libXpresent
-          libXfixes
+          libxfixes
           libxext
         ]
       }:$out/lib" \
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 9f1b1245892b..febb165c4ff1 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -18,7 +18,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -52,7 +52,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libdrm
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 3a0499394e8d..fd5301427827 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -19,7 +19,7 @@
   libXft,
   fontconfig,
   libXrender,
-  libXfixes,
+  libxfixes,
   libx11,
   libXi,
   libXrandr,
@@ -47,7 +47,7 @@ let
     libXft
     fontconfig
     libXrender
-    libXfixes
+    libxfixes
     libx11
     libXi
     libXrandr
diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index 8fd7917ad2fb..372d4bb9a709 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -11,7 +11,7 @@
   linuxHeaders,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libusb1,
   udev,
   udevCheckHook,
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication rec {
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [
     libx11
     libxext
-    libXfixes
+    libxfixes
     libusb1
     udev
     bluez
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index 6c04aca83524..a329a9676fcf 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -7,7 +7,7 @@
   autoconf-archive,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libxcomposite,
   libXinerama,
   pkg-config,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxext
-    libXfixes
+    libxfixes
     libxcomposite
     libXinerama
     libbsd
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index e24bfec569b1..e1746f41aef7 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -22,7 +22,7 @@
   libXScrnSaver,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libxtst,
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXScrnSaver
       libxcursor
       libxext
-      libXfixes
+      libxfixes
       libXi
       libXrandr
       libxtst
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index 5dd1173d2908..fcd426ab02d3 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libx11,
   libxcursor,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libXrender,
   makeDesktopItem,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcursor
-    libXfixes
+    libxfixes
     libXrandr
     libXrender
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 62c3bb066f79..808542bdaef6 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -31,7 +31,7 @@
   libXrandr,
   libxcomposite,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrender,
   libXtst,
   libXScrnSaver,
@@ -174,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 33c7186002d1..45f0860dc75f 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -25,7 +25,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index 9b8fa858f0fc..69c0eec48fe9 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -10,7 +10,7 @@
   libxcb,
   libXrandr,
   libXinerama,
-  libXfixes,
+  libxfixes,
   dbus,
   libdrm,
   systemd,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libxcb
     libXrandr
     libXinerama
-    libXfixes
+    libxfixes
     dbus
     systemd
   ];
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index cabcfd9748f3..1e0b2dcdad43 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -9,7 +9,7 @@
   alsa-lib,
   openssl,
   libXrandr,
-  libXfixes,
+  libxfixes,
   libxext,
   libXrender,
   libXinerama,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     glib
     gst_all_1.gst-plugins-base
     libxext
-    libXfixes
+    libxfixes
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index e8241df28fea..ca60db8e07e5 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -4,7 +4,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   stdenv,
   lib,
@@ -50,7 +50,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libxkbcommon
     libXrandr
     nspr
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 1c53eb56a7f6..cef9e752ba22 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -31,7 +31,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libxkbfile,
   pango,
@@ -67,7 +67,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXrandr
     libxkbfile
     pango
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 3857a7fea26c..67bf667a555b 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -24,7 +24,7 @@
   bash,
   libxcomposite,
   libxdamage,
-  libXfixes,
+  libxfixes,
   libXtst,
   nss,
   libXxf86vm,
@@ -94,7 +94,7 @@ buildFHSEnv {
     cairo
     libxcomposite
     libxdamage
-    libXfixes
+    libxfixes
     libXtst
     nss
     libXxf86vm
diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 0433d0bd2c2b..72d1e5ad137e 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libxext,
   libXi,
-  libXfixes,
+  libxfixes,
   pkg-config,
   asciidoc,
   libxslt,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libXi
-    libXfixes
+    libxfixes
   ];
 
   prePatch = ''
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 6d28b77f9e78..e4548aef02c9 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -29,7 +29,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index f1aaccb3e4c8..f20aa38e4886 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -10,7 +10,7 @@
   libice,
   libxkbcommon,
   libxshmfence,
-  libXfixes,
+  libxfixes,
   libXt,
   libXi,
   libxcursor,
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
     libXi
     libXft
     libxcursor
-    libXfixes
+    libxfixes
     libXScrnSaver
     libxcomposite
     libxdamage
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 7ac78a887677..19dbb32b0ebb 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -11,7 +11,7 @@
   libXi,
   libXinerama,
   libXft,
-  libXfixes,
+  libxfixes,
   libXtst,
   libx11,
   libxext,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXi
       libXinerama
       libXft
-      libXfixes
+      libxfixes
       libXtst
       libx11
       libxext
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 3e3d56926619..f1136587666f 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -15,7 +15,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libgbm,
   expat,
@@ -84,7 +84,7 @@ let
       libxcomposite
       libxdamage
       libxext
-      libXfixes
+      libxfixes
       libXrandr
       libgbm
       expat
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 439aebabd6db..28446c075cb1 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -38,7 +38,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
index 68d6432c7c66..bfe3933a76fe 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libXmu,
   libXpm,
   pkg-config,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXmu
     libXpm
   ];
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index 13302585f2a8..53985f567903 100644
--- a/pkgs/by-name/xb/xbanish/package.nix
+++ b/pkgs/by-name/xb/xbanish/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXi,
   libXt,
-  libXfixes,
+  libxfixes,
   libxext,
 }:
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXi
     libXt
-    libXfixes
+    libxfixes
     libxext
   ];
 
diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
index db790b07630b..8a4cf832b49a 100644
--- a/pkgs/by-name/xf/xfce4-screenshooter/package.nix
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -14,7 +14,7 @@
   gtk-layer-shell,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libXtst,
   libxfce4ui,
   libxfce4util,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-layer-shell
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXtst
     libxfce4ui
     libxfce4util
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index e7080dedbe66..ef9bc2f3f53b 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxext,
   libxdamage,
-  libXfixes,
+  libxfixes,
   libxcb,
   libxcomposite,
   libxcursor,
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation rec {
     libx11
     libxext
     libxdamage
-    libXfixes
+    libxfixes
     libxcb
     libxcomposite
     libxcursor
diff --git a/pkgs/by-name/xp/xpointerbarrier/package.nix b/pkgs/by-name/xp/xpointerbarrier/package.nix
index b23d05f27118..a10c63b2d247 100644
--- a/pkgs/by-name/xp/xpointerbarrier/package.nix
+++ b/pkgs/by-name/xp/xpointerbarrier/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXfixes,
+  libxfixes,
   libXrandr,
   gitUpdater,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXfixes
+    libxfixes
     libXrandr
   ];
 
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 35c259fbe70b..d05978be289d 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -16,7 +16,7 @@
   libxaw,
   libxdmcp,
   libxext,
-  libXfixes,
+  libxfixes,
   libXfont2,
   libXmu,
   libXpm,
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libxaw
     libxdmcp
     libxext
-    libXfixes
+    libxfixes
     libXfont2
     libXmu
     libXpm
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 0e403d37c562..bb9d411a3f80 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -23,7 +23,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXpm,
   libXt,
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdmcp
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXpm
     libXt
diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index df02b1f8910d..95f6bcf688b7 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libxext,
   libdrm,
-  libXfixes,
+  libxfixes,
   wayland,
   wayland-scanner,
   libffi,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libva1-minimal
     libx11
     libxext
-    libXfixes
+    libxfixes
     wayland
     libffi
     libGL
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 64bb0b93f854..7e383fa49352 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcb,
   libxext,
-  libXfixes,
+  libxfixes,
   wayland,
   libffi,
   libGL,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcb
     libxext
-    libXfixes
+    libxfixes
     wayland
     libffi
     libGL
diff --git a/pkgs/development/libraries/libva/utils.nix b/pkgs/development/libraries/libva/utils.nix
index 1daa13398b2e..8b828e33d26e 100644
--- a/pkgs/development/libraries/libva/utils.nix
+++ b/pkgs/development/libraries/libva/utils.nix
@@ -9,7 +9,7 @@
   libva,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   wayland,
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libva
     libx11
     libxext
-    libXfixes
+    libxfixes
     wayland
   ];
 
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index a56eec2b9051..d5f01dbb6cd2 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -75,7 +75,7 @@
   freetype,
   fontconfig,
   libx11,
-  libXfixes,
+  libxfixes,
   libXrender,
   libxcursor,
   gl2ps,
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     vtkPackages.pdal
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libXfixes
+    libxfixes
     libXrender
     libxcursor
   ]
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 2d259293de7a..cedefa6c2d15 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (self: {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index a6c2dc240379..39c4332cac94 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -32,7 +32,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libxkbcommon,
@@ -590,7 +590,7 @@ let
             libx11
             libxcursor
             libxext
-            libXfixes
+            libxfixes
             libXi
             libXinerama
             libXrandr
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index e7659275e8fa..6b65e04beba1 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -13,7 +13,7 @@
   glib,
   libxcomposite,
   libxdamage,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libgbm,
   libgcc,
@@ -47,7 +47,7 @@ let
       glib
       libxcomposite
       libxdamage
-      libXfixes
+      libxfixes
       libXrandr
       libgbm
       libgcc.lib
