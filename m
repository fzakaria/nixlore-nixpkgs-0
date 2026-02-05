From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] various: rename references from libXdamage to libxdamage
Date: Thu, 05 Feb 2026 21:16:01 +0000
Message-ID: <487427.patch.e733896f5a54@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/e733896f5a54455d86a2862b60f975bfba6a6ef1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/networking/browsers/chromium/common.nix   | 6 +++---
 .../networking/instant-messengers/discord/linux.nix         | 6 +++---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 4 ++--
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix          | 4 ++--
 pkgs/by-name/_1/_1password-gui/linux.nix                    | 4 ++--
 pkgs/by-name/an/animeko/package.nix                         | 4 ++--
 pkgs/by-name/bl/bluemail/package.nix                        | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/ci/cinnamon/package.nix                        | 4 ++--
 pkgs/by-name/cl/clutter/package.nix                         | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                          | 6 +++---
 pkgs/by-name/fi/find-cursor/package.nix                     | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                         | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix             | 4 ++--
 pkgs/by-name/gt/gtk2/package.nix                            | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mu/muffin/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                        | 4 ++--
 pkgs/by-name/pc/pcloud/package.nix                          | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 6 +++---
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                       | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 6 +++---
 pkgs/by-name/ta/tana/package.nix                            | 4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix                      | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                           | 4 ++--
 pkgs/by-name/to/todesk/package.nix                          | 4 ++--
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/wa/waveterm/package.nix                        | 4 ++--
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/xf/xfdashboard/package.nix                     | 4 ++--
 pkgs/by-name/xf/xfwm4/package.nix                           | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                           | 4 ++--
 pkgs/by-name/xu/xunlei-uos/package.nix                      | 4 ++--
 pkgs/by-name/xw/xwinmosaic/package.nix                      | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                   | 4 ++--
 pkgs/desktops/mate/marco/default.nix                        | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix        | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/jcef.nix           | 4 ++--
 pkgs/development/tools/replay-io/default.nix                | 4 ++--
 pkgs/development/web/playwright/chromium-headless-shell.nix | 4 ++--
 pkgs/os-specific/linux/conky/default.nix                    | 6 +++---
 55 files changed, 116 insertions(+), 116 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 36e33f60b138..3b02cb75b291 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -46,7 +46,7 @@
   libxkbfile,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -181,7 +181,7 @@ let
             libxkbfile
             libxcomposite
             libxcursor
-            libXdamage
+            libxdamage
             libXfixes
             libGL
             libdrm
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 217faaac4e83..abd60c290aa1 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -70,7 +70,7 @@
   pciutils,
   protobuf,
   speechd-minimal,
-  libXdamage,
+  libxdamage,
   at-spi2-core,
   pipewire,
   libva,
@@ -375,7 +375,7 @@ let
       pciutils
       protobuf
       speechd-minimal
-      libXdamage
+      libxdamage
       at-spi2-core
       pipewire
       libva
@@ -436,7 +436,7 @@ let
       pciutils
       protobuf
       speechd-minimal
-      libXdamage
+      libxdamage
       at-spi2-core
       pipewire
       libva
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 8e73ad125483..9789894ac06b 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -36,7 +36,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     cups
     libdrm
     libuuid
-    libXdamage
+    libxdamage
     libx11
     libXScrnSaver
     libXtst
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
       libuuid
       libva
       libxcursor
-      libXdamage
+      libxdamage
       libXext
       libXfixes
       libXi
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index def62439a348..9d5bf433da9e 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -16,7 +16,7 @@
   libx11,
   libXtst,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXrender,
   libXrandr,
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
     libx11
     libXtst
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXrender
     libXrandr
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 9622d6861f5f..ec12859911e6 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -11,7 +11,7 @@
   libXrandr,
   libx11,
   libXext,
-  libXdamage,
+  libxdamage,
   libXtst,
   libsm,
   libXfixes,
@@ -129,7 +129,7 @@ stdenv.mkDerivation rec {
         libXrandr
         libx11
         libXext
-        libXdamage
+        libxdamage
         libXtst
         libsm
         libXfixes
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 6f6696768b64..bd0fe99f7223 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXi,
   libXrandr,
@@ -50,7 +50,7 @@ let
       libx11
       libxcomposite
       libxcursor
-      libXdamage
+      libxdamage
       libXext
       libXi
       libXrandr
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index a8d336addfa6..d49e14163fad 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -20,7 +20,7 @@
   gtk3,
   libx11,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
           gtk3
           libx11
           libxcomposite
-          libXdamage
+          libxdamage
           libXext
           libXfixes
           libXrandr
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index d05e4a6a638a..fa6545657c7d 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -80,7 +80,7 @@
   thrift,
   libGL,
   libx11,
-  libXdamage,
+  libxdamage,
   nss,
   nspr,
 }:
@@ -231,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
     libGL
     libx11
-    libXdamage
+    libxdamage
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/by-name/bl/bluemail/package.nix b/pkgs/by-name/bl/bluemail/package.nix
index d8e70610d742..b131da910a02 100644
--- a/pkgs/by-name/bl/bluemail/package.nix
+++ b/pkgs/by-name/bl/bluemail/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   alsa-lib,
   nss,
-  libXdamage,
+  libxdamage,
   libdrm,
   libgbm,
   libxshmfence,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     gtk3
     alsa-lib
     nss
-    libXdamage
+    libxdamage
     libdrm
     libgbm
     libxshmfence
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 67120bde71b3..0326efd60dca 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -25,7 +25,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -116,7 +116,7 @@ let
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index d2ba38f50427..4a0c0499050e 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -23,7 +23,7 @@
   libsecret,
   libstartup_notification,
   libXtst,
-  libXdamage,
+  libxdamage,
   libgbm,
   muffin,
   networkmanager,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libsecret
     libstartup_notification
     libXtst
-    libXdamage
+    libxdamage
     libgbm
     muffin
     networkmanager
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index a6eb4a7bb363..99bf09fafdbe 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXext,
   libXfixes,
-  libXdamage,
+  libxdamage,
   libxcomposite,
   libXi,
   libxcb,
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     libGLU
     libXext
     libXfixes
-    libXdamage
+    libxdamage
     libxcomposite
     libXi
     libxcb
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 35fe38d33006..705e0b253353 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -7,7 +7,7 @@
   imlib2,
   libsm,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXft,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libsm
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXft
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 62f9164f5a39..f8d778e76810 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -24,7 +24,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -99,7 +99,7 @@ let
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
@@ -152,7 +152,7 @@ stdenv.mkDerivation {
     # for autopatchelf
     alsa-lib
     cups
-    libXdamage
+    libxdamage
     libXtst
     libdrm
     libgcrypt
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index 154d724205d7..55dd8ea134a8 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXdamage,
+  libxdamage,
   libXrender,
   libxcomposite,
   libXext,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXdamage
+    libxdamage
     libXrender
     libxcomposite
     libXext
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 181efb62df54..e3227b9048da 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -21,7 +21,7 @@
   zlib,
   libx11,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXdmcp,
   libXext,
   libXi,
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     icu
     libx11
     libxcursor
-    libXdamage
+    libxdamage
     libXdmcp
     libXext
     libXi
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 558f7407ffd1..040f33644c97 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -30,7 +30,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -126,7 +126,7 @@ let
       expat
       gdk-pixbuf
       dbus
-      libXdamage
+      libxdamage
       libXrandr
       atk
       pango
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 2e0915d81c7a..7432bdfb3403 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -29,7 +29,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -139,7 +139,7 @@ let
     libxcb
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index c0a6e03c4fbb..aa079d0f66d9 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -18,7 +18,7 @@
   libdrm,
   libva,
   libglvnd,
-  libXdamage,
+  libxdamage,
   libXi,
   libXrandr,
   libXfixes,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     vulkan-headers
     libdrm
     libva
-    libXdamage
+    libxdamage
     libXi
     libXrandr
     libXfixes
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index e7ab3bd6fcee..9b6d0230f8b3 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -14,7 +14,7 @@
   gobject-introspection,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXi,
   libXinerama,
   libXrandr,
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional xineramaSupport libXinerama
   ++ lib.optional cupsSupport cups
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libXdamage
+    libxdamage
   ];
 
   preConfigure = lib.optionalString (
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 75869c04bb44..3c4cbb4c23f8 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -14,7 +14,7 @@
   dbus,
   libXi,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXrandr,
   libxcomposite,
   libXext,
@@ -54,7 +54,7 @@ let
     dbus
     libXi
     libxcursor
-    libXdamage
+    libxdamage
     libXrandr
     libxcomposite
     libXext
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 2cbc5e8f8abd..b18c30b3252e 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -18,7 +18,7 @@
   libsm,
   libx11,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXdmcp,
   libXext,
   libXfixes,
@@ -75,7 +75,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcomposite
-    libXdamage
+    libxdamage
     libXdmcp
     libXext
     libXfixes
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 0954d1a34927..3b7701d2b795 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -29,7 +29,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -126,7 +126,7 @@ let
     libxcb
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index eac0caef6cee..f5cd66d97c2e 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -22,7 +22,7 @@
   libstartup_notification,
   libwacom,
   libxcvt,
-  libXdamage,
+  libxdamage,
   libxkbcommon,
   libXtst,
   mesa-gl-headers,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libstartup_notification
     libwacom
     libxcvt
-    libXdamage
+    libxdamage
     libxkbcommon
     pipewire
     udev
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 4a096a4af1f6..0470fe321a0c 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -22,7 +22,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index a5f1c4f2e82f..ff9e84ddd5d4 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -22,7 +22,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 0f0f637c8f12..62199f8631e3 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -32,7 +32,7 @@
   gsettings-desktop-schemas,
   gtk3,
   libdbusmenu-gtk2,
-  libXdamage,
+  libxdamage,
   nss,
   udev,
 }:
@@ -73,7 +73,7 @@ stdenv.mkDerivation {
     fuse
     gtk3
     libdbusmenu-gtk2
-    libXdamage
+    libxdamage
     nss
     udev
   ];
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index d500b2ba5b45..687b770cb3d3 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -18,7 +18,7 @@
   libxcb,
   libXi,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXrandr,
   libxcomposite,
   libXext,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libxcb
     libXi
     libxcursor
-    libXdamage
+    libxdamage
     libXrandr
     libxcomposite
     libXext
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index a58cae2371d8..0af4af2b7a86 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -22,7 +22,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 042d4c9384cd..a1936fc905ec 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -128,7 +128,7 @@ stdenv.mkDerivation {
           libx11
           libxcomposite
           libxcursor
-          libXdamage
+          libxdamage
           libXext
           libXfixes
           libXi
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 21c62a86c6ac..de682963a859 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -28,7 +28,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     cups
     libdrm
     libuuid
-    libXdamage
+    libxdamage
     libx11
     libXScrnSaver
     libXtst
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libuuid
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 0ee8e3b6c69c..12d54f15713c 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -16,7 +16,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -50,7 +50,7 @@ let
     gtk3
     libx11
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 8cd4430ee553..8d7bd0361819 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -27,7 +27,7 @@
   libxcb,
   libXi,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXrandr,
   libxcomposite,
   libXext,
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 0ee88e9bcf35..a8c15adfe669 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXft,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXinerama,
   libjpeg,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXft
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXinerama
     libjpeg
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 0d149876c03a..87a3ab6d77fc 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -23,7 +23,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     gcc-unwrapped
     gtk3
     libdrm
-    libXdamage
+    libxdamage
     libx11
     libXScrnSaver
     libXtst
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxshmfence
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index 950cf0ff6d82..4f489341dcb1 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -2,7 +2,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -48,7 +48,7 @@ let
     libx11
     libxcb
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libxkbcommon
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index bc6126f35a32..912e96b4192b 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -29,7 +29,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -65,7 +65,7 @@ let
     libx11
     libxcb
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXrandr
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 5a3b4177d2bb..d29a57b9ea33 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -14,7 +14,7 @@
   libXinerama,
   libXrender,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libx11,
   libXrandr,
   librsvg,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     libXinerama
     libXrender
     libxcomposite
-    libXdamage
+    libxdamage
     libx11
     libXrandr
     librsvg
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index c05504d222a6..759aa5323e11 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -23,7 +23,7 @@
   libGL,
   bash,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXfixes,
   libXtst,
   nss,
@@ -93,7 +93,7 @@ buildFHSEnv {
     procps
     cairo
     libxcomposite
-    libXdamage
+    libxdamage
     libXfixes
     libXtst
     nss
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 843b4319146f..bfd17e982d63 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -27,7 +27,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index cf9eb816086f..7f3d28687dfc 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -16,7 +16,7 @@
   libxcursor,
   libXScrnSaver,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXtst,
   libXrandr,
   alsa-lib,
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
     libXfixes
     libXScrnSaver
     libxcomposite
-    libXdamage
+    libxdamage
     libXtst
     libXrandr
     atk
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 6513226bfc29..9f54e9da8888 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -13,7 +13,7 @@
   cairo,
   libx11,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -82,7 +82,7 @@ let
       cairo
       libx11
       libxcomposite
-      libXdamage
+      libxdamage
       libXext
       libXfixes
       libXrandr
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 9f8e90c2a9a1..888b18f5d6e3 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -36,7 +36,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/xf/xfdashboard/package.nix b/pkgs/by-name/xf/xfdashboard/package.nix
index cdb8f0ebb940..333c4851cbc4 100644
--- a/pkgs/by-name/xf/xfdashboard/package.nix
+++ b/pkgs/by-name/xf/xfdashboard/package.nix
@@ -11,7 +11,7 @@
   gettext,
   libxcomposite,
   libXinerama,
-  libXdamage,
+  libxdamage,
   libx11,
   libwnck,
   libxfce4ui,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libx11
     libxcomposite
-    libXdamage
+    libxdamage
     libXinerama
     libwnck
     libxfce4ui
diff --git a/pkgs/by-name/xf/xfwm4/package.nix b/pkgs/by-name/xf/xfwm4/package.nix
index ed8e2fa7632b..e3b1342253bd 100644
--- a/pkgs/by-name/xf/xfwm4/package.nix
+++ b/pkgs/by-name/xf/xfwm4/package.nix
@@ -10,7 +10,7 @@
   dbus-glib,
   libepoxy,
   gtk3,
-  libXdamage,
+  libxdamage,
   libstartup_notification,
   libxfce4ui,
   libxfce4util,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-glib
     libepoxy
     gtk3
-    libXdamage
+    libxdamage
     libstartup_notification
     libxfce4ui
     libxfce4util
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index b263d39408de..877a95dcaea6 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -13,7 +13,7 @@
   makeShellWrapper,
   libx11,
   libXext,
-  libXdamage,
+  libxdamage,
   libXfixes,
   libxcb,
   libxcomposite,
@@ -73,7 +73,7 @@ stdenvNoCC.mkDerivation rec {
     libx11
     libx11
     libXext
-    libXdamage
+    libxdamage
     libXfixes
     libxcb
     libxcomposite
diff --git a/pkgs/by-name/xu/xunlei-uos/package.nix b/pkgs/by-name/xu/xunlei-uos/package.nix
index 02cc121439c3..bc1e494635d3 100644
--- a/pkgs/by-name/xu/xunlei-uos/package.nix
+++ b/pkgs/by-name/xu/xunlei-uos/package.nix
@@ -12,7 +12,7 @@
   alsa-lib,
   dbus-glib,
   libXtst,
-  libXdamage,
+  libxdamage,
   libXScrnSaver,
 }:
 
@@ -47,7 +47,7 @@ let
       alsa-lib
       dbus-glib
       libXtst
-      libXdamage
+      libxdamage
       libXScrnSaver
     ];
 
diff --git a/pkgs/by-name/xw/xwinmosaic/package.nix b/pkgs/by-name/xw/xwinmosaic/package.nix
index c8e67dbd17e5..0a45662bb9df 100644
--- a/pkgs/by-name/xw/xwinmosaic/package.nix
+++ b/pkgs/by-name/xw/xwinmosaic/package.nix
@@ -6,7 +6,7 @@
   gtk2,
   cmake,
   pkg-config,
-  libXdamage,
+  libxdamage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     gtk2
-    libXdamage
+    libxdamage
   ];
 
   postPatch = ''
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index 77b627c97e3a..b09b1a7df3e7 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -9,7 +9,7 @@
   kguiaddons,
   kwindowsystem,
   layer-shell-qt,
-  libXdamage,
+  libxdamage,
   libXdmcp,
   libXtst,
   libdbusmenu,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     kguiaddons
     kwindowsystem
     layer-shell-qt
-    libXdamage
+    libxdamage
     libXdmcp
     libXtst
     libdbusmenu
diff --git a/pkgs/desktops/mate/marco/default.nix b/pkgs/desktops/mate/marco/default.nix
index 276f473c9af0..739a01a1e765 100644
--- a/pkgs/desktops/mate/marco/default.nix
+++ b/pkgs/desktops/mate/marco/default.nix
@@ -11,7 +11,7 @@
   libxml2,
   libcanberra-gtk3,
   libgtop,
-  libXdamage,
+  libxdamage,
   libXpresent,
   libXres,
   libstartup_notification,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libcanberra-gtk3
     libgtop
-    libXdamage
+    libxdamage
     libXpresent
     libXres
     libstartup_notification
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index c6a7cb028440..d57ae944cdaf 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -11,7 +11,7 @@
   debugBuild ? false,
   withJcef ? true,
 
-  libXdamage,
+  libxdamage,
   libXxf86vm,
   libXrandr,
   libXi,
@@ -135,7 +135,7 @@ jdk.overrideAttrs (oldAttrs: rec {
     # Build the set of output library directories to rpath against
     LIBDIRS="${
       lib.makeLibraryPath [
-        libXdamage
+        libxdamage
         libXxf86vm
         libXrandr
         libXi
diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 3fc6e43ba559..2bc5004691aa 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -21,7 +21,7 @@
   nspr,
   libGL,
   libx11,
-  libXdamage,
+  libxdamage,
   boost,
   thrift,
   cef-binary,
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     boost
     libGL
     libx11
-    libXdamage
+    libxdamage
     nss
     nspr
     thrift20
diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index fcb0be5a3a08..96603815f3fb 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -8,7 +8,7 @@
   libcxx,
   libx11,
   libXt,
-  libXdamage,
+  libxdamage,
   glib,
   gtk3,
   dbus-glib,
@@ -63,7 +63,7 @@ rec {
       glib
       gtk3
       libx11
-      libXdamage
+      libxdamage
       libXt
     ];
     installPhase = ''
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 4ce6db72ac55..e7659275e8fa 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -12,7 +12,7 @@
   at-spi2-atk,
   glib,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXfixes,
   libXrandr,
   libgbm,
@@ -46,7 +46,7 @@ let
       at-spi2-atk
       glib
       libxcomposite
-      libXdamage
+      libxdamage
       libXfixes
       libXrandr
       libgbm
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index c9ba00d790b0..4bbd077de57c 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -40,7 +40,7 @@
   wayland-protocols,
   wayland-scanner,
   xdamageSupport ? x11Support,
-  libXdamage ? null,
+  libxdamage ? null,
   doubleBufferSupport ? x11Support,
   imlib2Support ? x11Support,
   imlib2 ? null,
@@ -76,7 +76,7 @@ assert docsSupport -> pandoc != null && python3 != null;
 
 assert ncursesSupport -> ncurses != null;
 
-assert xdamageSupport -> x11Support && libXdamage != null;
+assert xdamageSupport -> x11Support && libxdamage != null;
 assert imlib2Support -> x11Support && imlib2 != null;
 assert luaSupport -> lua != null;
 assert luaImlib2Support -> luaSupport && imlib2Support && toluapp != null;
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
   ]
-  ++ lib.optional xdamageSupport libXdamage
+  ++ lib.optional xdamageSupport libxdamage
   ++ lib.optional imlib2Support imlib2
   ++ lib.optional luaSupport lua
   ++ lib.optional luaImlib2Support imlib2
