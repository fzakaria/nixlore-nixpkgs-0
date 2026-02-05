From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] various: rename references from libXcomposite to libxcomposite
Date: Thu, 05 Feb 2026 21:15:59 +0000
Message-ID: <487427.patch.a8971fc387e7@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/a8971fc387e793c1cabc12f5dd6594eca411670c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix           | 4 ++--
 pkgs/applications/misc/googleearth-pro/default.nix            | 4 ++--
 pkgs/applications/misc/subsurface/default.nix                 | 4 ++--
 .../networking/instant-messengers/discord/linux.nix           | 4 ++--
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix   | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix            | 4 ++--
 pkgs/by-name/_1/_1password-gui/linux.nix                      | 4 ++--
 pkgs/by-name/ar/arcan/package.nix                             | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                          | 4 ++--
 pkgs/by-name/cl/clutter/package.nix                           | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                           | 4 ++--
 pkgs/by-name/e1/e16/package.nix                               | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                            | 4 ++--
 pkgs/by-name/fi/filtr/package.nix                             | 4 ++--
 pkgs/by-name/fi/find-cursor/package.nix                       | 4 ++--
 pkgs/by-name/ga/gate12/package.nix                            | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                         | 4 ++--
 pkgs/by-name/gl/glava/package.nix                             | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                     | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix               | 4 ++--
 pkgs/by-name/gt/gtk2/package.nix                              | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                             | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                             | 4 ++--
 pkgs/by-name/ke/keeweb/package.nix                            | 4 ++--
 pkgs/by-name/li/libaosd/package.nix                           | 4 ++--
 pkgs/by-name/ma/maim/package.nix                              | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                    | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                            | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                          | 4 ++--
 pkgs/by-name/pl/pluginval/package.nix                         | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix                   | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                  | 4 ++--
 pkgs/by-name/po/postman/linux.nix                             | 4 ++--
 pkgs/by-name/pr/premid/package.nix                            | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                            | 4 ++--
 pkgs/by-name/ra/ragnarwm/package.nix                          | 4 ++--
 pkgs/by-name/re/reevr/package.nix                             | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                       | 4 ++--
 pkgs/by-name/sc/scrot/package.nix                             | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                            | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix                | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                         | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix                   | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                     | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix                   | 4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix                  | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                      | 4 ++--
 pkgs/by-name/ta/tana/package.nix                              | 4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix                        | 4 ++--
 pkgs/by-name/ti/time12/package.nix                            | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                             | 4 ++--
 pkgs/by-name/to/todesk/package.nix                            | 4 ++--
 pkgs/by-name/up/upwork/package.nix                            | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                           | 4 ++--
 pkgs/by-name/wa/waveterm/package.nix                          | 4 ++--
 pkgs/by-name/we/webex/package.nix                             | 4 ++--
 pkgs/by-name/xf/xfdashboard/package.nix                       | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                             | 4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix                       | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix            | 4 ++--
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix    | 4 ++--
 pkgs/development/web/playwright/chromium-headless-shell.nix   | 4 ++--
 62 files changed, 124 insertions(+), 124 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 3c7423d355be..a52decafd9a9 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -44,7 +44,7 @@
   libxcb-image,
   libxcb-cursor,
   libxkbfile,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -179,7 +179,7 @@ let
             libice
             libsm
             libxkbfile
-            libXcomposite
+            libxcomposite
             libXcursor
             libXdamage
             libXfixes
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 048fef878ff1..66548790b5bb 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -8,7 +8,7 @@
   libGLU,
   libsm,
 
-  libXcomposite,
+  libxcomposite,
   libXi,
   libXrender,
   libx11,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     libGLU
     libsm
     libx11
-    libXcomposite
+    libxcomposite
     libXi
     libXrender
     libproxy
diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index a2014e91f357..7922e5fd0eb6 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -24,7 +24,7 @@
   qtsvg,
   qttools,
   qtpositioning,
-  libXcomposite,
+  libxcomposite,
   bluez,
   writeScript,
 }:
@@ -89,7 +89,7 @@ let
     buildInputs = [
       qtbase
       qtlocation
-      libXcomposite
+      libxcomposite
     ];
 
     dontWrapQtApps = true;
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 1ffa22e29157..96b1f3517638 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -34,7 +34,7 @@
   libva,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       libglvnd
       libnotify
       libx11
-      libXcomposite
+      libxcomposite
       libunity
       libuuid
       libva
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index ce1f5800080f..def62439a348 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -15,7 +15,7 @@
   libvpx,
   libx11,
   libXtst,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXrender,
@@ -82,7 +82,7 @@ stdenv.mkDerivation {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXtst
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXrender
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 141003fea259..63283b543e32 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -6,7 +6,7 @@
   fontconfig,
   gccForLibs,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -48,7 +48,7 @@ let
       fontconfig
       gccForLibs
       libx11
-      libXcomposite
+      libxcomposite
       libXcursor
       libXdamage
       libXext
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index dc1ec0ab6edf..a8d336addfa6 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -19,7 +19,7 @@
   glib,
   gtk3,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
           glib
           gtk3
           libx11
-          libXcomposite
+          libxcomposite
           libXdamage
           libXext
           libXfixes
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 60bddc6b74d7..fab93e66b9ab 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -15,7 +15,7 @@
   libGL,
   libx11,
   libxau,
-  libXcomposite,
+  libxcomposite,
   libXdmcp,
   libXfixes,
   libdrm,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxau
-    libXcomposite
+    libxcomposite
     libXdmcp
     libXfixes
     libdrm
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 9eb7cd79f5cf..4baa380e8d88 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -23,7 +23,7 @@
   qt6,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -114,7 +114,7 @@ let
     libGL
     libxkbcommon
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index 85605a791551..a6eb4a7bb363 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -9,7 +9,7 @@
   libXext,
   libXfixes,
   libXdamage,
-  libXcomposite,
+  libxcomposite,
   libXi,
   libxcb,
   cogl,
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     libXext
     libXfixes
     libXdamage
-    libXcomposite
+    libxcomposite
     libXi
     libxcb
     libinput
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index 2a09cc2e6f5b..4d308b84cfb1 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 96d3f75d26b1..35fe38d33006 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -6,7 +6,7 @@
   freetype,
   imlib2,
   libsm,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     imlib2
     libsm
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 152ae1444684..3882ee8d723a 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -22,7 +22,7 @@
   libGL,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -97,7 +97,7 @@ let
     libGL
     libx11
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/fi/filtr/package.nix b/pkgs/by-name/fi/filtr/package.nix
index 3c98464742e3..c1540d749560 100644
--- a/pkgs/by-name/fi/filtr/package.nix
+++ b/pkgs/by-name/fi/filtr/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index 2bfb13bf9eb1..154d724205d7 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXdamage,
   libXrender,
-  libXcomposite,
+  libxcomposite,
   libXext,
   installShellFiles,
   git,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXdamage
     libXrender
-    libXcomposite
+    libxcomposite
     libXext
   ];
   preInstall = "mkdir -p $out/share/man/man1";
diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
index 605bf204a2c6..a872127a6122 100644
--- a/pkgs/by-name/ga/gate12/package.nix
+++ b/pkgs/by-name/ga/gate12/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index da40f0391925..891f4f141601 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -28,7 +28,7 @@
   libGL,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -133,7 +133,7 @@ let
       cairo
       freetype
       fontconfig
-      libXcomposite
+      libxcomposite
       libXfixes
       libXrender
       gtk3
diff --git a/pkgs/by-name/gl/glava/package.nix b/pkgs/by-name/gl/glava/package.nix
index 0da6de347c0e..c564ca63b11e 100644
--- a/pkgs/by-name/gl/glava/package.nix
+++ b/pkgs/by-name/gl/glava/package.nix
@@ -10,7 +10,7 @@
   libXrandr,
   libXrender,
   libpulseaudio,
-  libXcomposite,
+  libxcomposite,
   enableGlfw ? false,
   glfw,
   runtimeShell,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXrender
     libpulseaudio
-    libXcomposite
+    libxcomposite
   ]
   ++ optional enableGlfw glfw;
 
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index e91859e11ffd..c6bf6a951fe9 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -27,7 +27,7 @@
   libkrb5,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -137,7 +137,7 @@ let
     libpng
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 4d294f23e875..c0a6e03c4fbb 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -7,7 +7,7 @@
   ninja,
   addDriverRunpath,
   pkg-config,
-  libXcomposite,
+  libxcomposite,
   libpulseaudio,
   dbus,
   ffmpeg,
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libXcomposite
+    libxcomposite
     libpulseaudio
     dbus
     ffmpeg
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index c8c62632c9ef..af187922aff9 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -12,7 +12,7 @@
   gettext,
   glib,
   gobject-introspection,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXi,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
-    libXcomposite
+    libxcomposite
     libXcursor
     libXi
     libXrandr
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 1c4be651ac36..6d96eeb02156 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -16,7 +16,7 @@
   libXcursor,
   libXdamage,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXfixes,
   libXrender,
@@ -56,7 +56,7 @@ let
     libXcursor
     libXdamage
     libXrandr
-    libXcomposite
+    libxcomposite
     libXext
     libXfixes
     libxcb
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 818b98361f06..2cbc5e8f8abd 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -17,7 +17,7 @@
   libice,
   libsm,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXdmcp,
   libXext,
@@ -74,7 +74,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXcomposite
+    libxcomposite
     libXdamage
     libXdmcp
     libXext
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index c621e7523443..e33bbbbe447c 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -20,7 +20,7 @@
   libappindicator,
   xdotool,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXrandr,
   libXScrnSaver,
@@ -56,7 +56,7 @@ let
     nss
     udev
     libx11
-    libXcomposite
+    libxcomposite
     libXext
     libXrandr
     libXScrnSaver
diff --git a/pkgs/by-name/li/libaosd/package.nix b/pkgs/by-name/li/libaosd/package.nix
index f5a1523db237..30b7fa1fcdef 100644
--- a/pkgs/by-name/li/libaosd/package.nix
+++ b/pkgs/by-name/li/libaosd/package.nix
@@ -6,7 +6,7 @@
   cairo,
   pango,
   libx11,
-  libXcomposite,
+  libxcomposite,
   autoconf,
   automake,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     pango
     libx11
-    libXcomposite
+    libxcomposite
   ];
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 7ee140db3357..bbbf7b8952e9 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -15,7 +15,7 @@
   libXext,
   libXfixes,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   slop,
   icu,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libXext
     libXfixes
     libXrandr
-    libXcomposite
+    libxcomposite
     slop
     icu
   ];
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 34238f82135a..58f13c90550f 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -27,7 +27,7 @@
   libkrb5,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -124,7 +124,7 @@ let
     libpng
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 12fe3f2bfb65..71ec8d983ba2 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -20,7 +20,7 @@
   libxcvt,
   libGL,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     # X11 client
     gtk4
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index 110aa3c1f460..92f4c0c3c0d5 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -20,7 +20,7 @@
   libGL,
   libice,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libice
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index 0151308a8a78..ee4654d74ce8 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 8796298f91f2..67a01093f683 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -20,7 +20,7 @@
   libXcursor,
   libXdamage,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXfixes,
   libXrender,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     libXcursor
     libXdamage
     libXrandr
-    libXcomposite
+    libxcomposite
     libXext
     libXfixes
     libXrender
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index c3e2ea5bda34..5c60dfce51ba 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -20,7 +20,7 @@
   gtk3,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index accfad694de6..5a16acec2702 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -18,7 +18,7 @@
   glib,
   gtk3,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -126,7 +126,7 @@ stdenv.mkDerivation {
           libsecret
           libuuid
           libx11
-          libXcomposite
+          libxcomposite
           libXcursor
           libXdamage
           libXext
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 48fdafb2d92f..c5c4bb444bac 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -26,7 +26,7 @@
   libuuid,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     gtk3
     libnotify
     libx11
-    libXcomposite
+    libxcomposite
     libuuid
     libXcursor
     libXdamage
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index 34218a427269..c12db25f8788 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index 9952dab49948..d2db66f4d2a1 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXft,
   libXcursor,
-  libXcomposite,
+  libxcomposite,
   conf ? null,
   nixosTests,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXft
     libXcursor
-    libXcomposite
+    libxcomposite
   ];
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
index 6e5805f60f43..7e715efab4e2 100644
--- a/pkgs/by-name/re/reevr/package.nix
+++ b/pkgs/by-name/re/reevr/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index ed0d42ff893f..e2aa268bbee8 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -14,7 +14,7 @@
   gtk3,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -49,7 +49,7 @@ let
     glib
     gtk3
     libx11
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index b5f3e262c37c..48ab0e863579 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXext,
   libXfixes,
-  libXcomposite,
+  libxcomposite,
   libXinerama,
   pkg-config,
   libbsd,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXext
     libXfixes
-    libXcomposite
+    libxcomposite
     libXinerama
     libbsd
   ];
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 441ace6637c1..831b60e4cdc5 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 5749b1c4b7d6..9c85370e2797 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -29,7 +29,7 @@
   libXcursor,
   libXdamage,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXfixes,
   libXrender,
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libx11
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index f7d9efa4cfe3..0ee88e9bcf35 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -5,7 +5,7 @@
   xorgproto,
   libx11,
   libXft,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXinerama,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libx11
     libXft
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXinerama
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index e72fe819b296..66427c8c5a84 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -21,7 +21,7 @@
   libgbm,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     libx11
-    libXcomposite
+    libxcomposite
     libxshmfence
     libXcursor
     libXdamage
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index f386ad168822..57f68981bfbc 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index 96c460283e4a..4119ad75bbe9 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index f0112d681358..0b901dd47047 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index 7de44595250d..f85feb3e2215 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index fa732607fd0f..950cf0ff6d82 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -1,7 +1,7 @@
 {
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -47,7 +47,7 @@ let
     libdrm
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 2b15f9f67627..bc6126f35a32 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -28,7 +28,7 @@
   nspr,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -64,7 +64,7 @@ let
     nspr
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
index e5a065fa0d9d..c524008a7b71 100644
--- a/pkgs/by-name/ti/time12/package.nix
+++ b/pkgs/by-name/ti/time12/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 8298582e3797..5a3b4177d2bb 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -13,7 +13,7 @@
   gtk3,
   libXinerama,
   libXrender,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libx11,
   libXrandr,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     gtk3
     libXinerama
     libXrender
-    libXcomposite
+    libxcomposite
     libXdamage
     libx11
     libXrandr
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 26d30fdd118d..c05504d222a6 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -22,7 +22,7 @@
   libXi,
   libGL,
   bash,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXfixes,
   libXtst,
@@ -92,7 +92,7 @@ buildFHSEnv {
     libGL
     procps
     cairo
-    libXcomposite
+    libxcomposite
     libXdamage
     libXfixes
     libXtst
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index c6f0ed9457b9..8653295496d9 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -25,7 +25,7 @@
   libuuid,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     libuuid
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index f878830d6940..fe337b095295 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -15,7 +15,7 @@
   libXi,
   libXcursor,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXtst,
   libXrandr,
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
     libXcursor
     libXfixes
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXdamage
     libXtst
     libXrandr
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 2185a9b71fe3..6513226bfc29 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -12,7 +12,7 @@
   pango,
   cairo,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -81,7 +81,7 @@ let
       pango
       cairo
       libx11
-      libXcomposite
+      libxcomposite
       libXdamage
       libXext
       libXfixes
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 9057f8808c5a..5806aff40c57 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -34,7 +34,7 @@
   pango,
   zlib,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     libxcrypt-legacy
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/xf/xfdashboard/package.nix b/pkgs/by-name/xf/xfdashboard/package.nix
index 0ffd6e353ce2..cdb8f0ebb940 100644
--- a/pkgs/by-name/xf/xfdashboard/package.nix
+++ b/pkgs/by-name/xf/xfdashboard/package.nix
@@ -9,7 +9,7 @@
   wrapGAppsHook3,
   clutter,
   gettext,
-  libXcomposite,
+  libxcomposite,
   libXinerama,
   libXdamage,
   libx11,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libx11
-    libXcomposite
+    libxcomposite
     libXdamage
     libXinerama
     libwnck
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 493cf8643969..27c24a0b9909 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -16,7 +16,7 @@
   libXdamage,
   libXfixes,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXi,
   libXrender,
@@ -76,7 +76,7 @@ stdenvNoCC.mkDerivation rec {
     libXdamage
     libXfixes
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXi
     libXrender
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 086854c838df..b0472fb3fc52 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXft,
   libXmu,
   libXrandr,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXcomposite
+    libxcomposite
     libXft
     libXmu
     libXrandr
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index d9b76eec4571..d4d575b6be7d 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -27,7 +27,7 @@
   icu,
   libdrm,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXext,
   libXi,
@@ -125,7 +125,7 @@ stdenv.mkDerivation (
 
           # X11 libs
           libx11
-          libXcomposite
+          libxcomposite
           libXext
           libXi
           libXrender
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 20bd8a7e2560..0137621c10fa 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -42,7 +42,7 @@
   harfbuzz,
   icu,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXi,
   libXrender,
@@ -147,7 +147,7 @@ stdenv.mkDerivation rec {
     freetype
     # X11 libs
     libx11
-    libXcomposite
+    libxcomposite
     libXext
     libXi
     libXrender
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 5c76ef66c874..4ce6db72ac55 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -11,7 +11,7 @@
   alsa-lib,
   at-spi2-atk,
   glib,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXfixes,
   libXrandr,
@@ -45,7 +45,7 @@ let
       alsa-lib
       at-spi2-atk
       glib
-      libXcomposite
+      libxcomposite
       libXdamage
       libXfixes
       libXrandr
