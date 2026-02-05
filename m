From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] various: rename references from libXtst to libxtst
Date: Thu, 05 Feb 2026 21:16:17 +0000
Message-ID: <487427.patch.837ce569f850@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/837ce569f8505ab3ff9adfde1404bad0dad837b8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../editors/android-studio-for-platform/common.nix          | 4 ++--
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/editors/eclipse/build-eclipse.nix         | 6 +++---
 pkgs/applications/editors/eclipse/default.nix               | 4 ++--
 pkgs/applications/graphics/rawtherapee/default.nix          | 4 ++--
 pkgs/applications/misc/goldendict-ng/default.nix            | 4 ++--
 pkgs/applications/misc/goldendict/default.nix               | 4 ++--
 pkgs/applications/misc/qMasterPassword/default.nix          | 4 ++--
 pkgs/applications/misc/rescuetime/default.nix               | 4 ++--
 pkgs/applications/networking/browsers/chromium/common.nix   | 6 +++---
 .../networking/browsers/firefox-bin/default.nix             | 4 ++--
 .../networking/instant-messengers/discord/linux.nix         | 6 +++---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 4 ++--
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix          | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/by-name/an/ansel/package.nix                           | 4 ++--
 pkgs/by-name/ar/art/package.nix                             | 4 ++--
 pkgs/by-name/at/at-spi2-core/package.nix                    | 4 ++--
 pkgs/by-name/au/audacity/package.nix                        | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/bu/bucklespring-libinput/package.nix           | 4 ++--
 pkgs/by-name/ca/caribou/package.nix                         | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix                 | 4 ++--
 pkgs/by-name/ci/cinnamon/package.nix                        | 4 ++--
 pkgs/by-name/co/copyq/package.nix                           | 4 ++--
 pkgs/by-name/cp/cpu-x/package.nix                           | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                         | 4 ++--
 pkgs/by-name/da/darktable/package.nix                       | 4 ++--
 pkgs/by-name/da/davmail/package.nix                         | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                        | 4 ++--
 pkgs/by-name/di/diodon/package.nix                          | 4 ++--
 pkgs/by-name/ec/eclipse-mat/package.nix                     | 6 +++---
 pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix     | 4 ++--
 pkgs/by-name/es/espanso/package.nix                         | 4 ++--
 pkgs/by-name/eu/eudic/package.nix                           | 4 ++--
 pkgs/by-name/fa/fastmail-desktop/linux.nix                  | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                          | 6 +++---
 pkgs/by-name/fi/filtr/package.nix                           | 4 ++--
 pkgs/by-name/fl/floorp-bin-unwrapped/package.nix            | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                         | 4 ++--
 pkgs/by-name/ga/gamehub/package.nix                         | 4 ++--
 pkgs/by-name/ga/gate12/package.nix                          | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/ha/hardinfo2/package.nix                       | 4 ++--
 pkgs/by-name/hi/hime/package.nix                            | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                         | 4 ++--
 pkgs/by-name/in/input-leap/package.nix                      | 4 ++--
 pkgs/by-name/it/itgmania/package.nix                        | 4 ++--
 pkgs/by-name/ja/jameica/package.nix                         | 4 ++--
 pkgs/by-name/ji/jitsi-meet-electron/package.nix             | 4 ++--
 pkgs/by-name/ju/juce/package.nix                            | 4 ++--
 pkgs/by-name/ka/kando/package.nix                           | 4 ++--
 pkgs/by-name/ke/keepassxc/package.nix                       | 4 ++--
 pkgs/by-name/ke/keeweb/package.nix                          | 4 ++--
 pkgs/by-name/ke/keym/package.nix                            | 4 ++--
 pkgs/by-name/ke/keynav/package.nix                          | 4 ++--
 pkgs/by-name/ke/keyspersecond/package.nix                   | 4 ++--
 pkgs/by-name/ki/kicad/base.nix                              | 4 ++--
 pkgs/by-name/ks/ksuperkey/package.nix                       | 4 ++--
 pkgs/by-name/la/lan-mouse/package.nix                       | 4 ++--
 pkgs/by-name/li/libfakekey/package.nix                      | 4 ++--
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix         | 4 ++--
 pkgs/by-name/ma/marvin/package.nix                          | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mi/mid2key/package.nix                         | 4 ++--
 pkgs/by-name/mo/mouse-actions-gui/package.nix               | 4 ++--
 pkgs/by-name/mo/mouse-actions/package.nix                   | 4 ++--
 pkgs/by-name/mu/muffin/package.nix                          | 4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix                 | 6 +++---
 pkgs/by-name/mu/mutter48/package.nix                        | 4 ++--
 pkgs/by-name/ol/olvid/package.nix                           | 4 ++--
 pkgs/by-name/op/open-vm-tools/package.nix                   | 4 ++--
 pkgs/by-name/op/openjfx/package.nix                         | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                        | 4 ++--
 pkgs/by-name/pl/pluginval/package.nix                       | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 6 +++---
 pkgs/by-name/pw/pwsafe/package.nix                          | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                          | 4 ++--
 pkgs/by-name/ra/ratpoison/package.nix                       | 4 ++--
 pkgs/by-name/re/reevr/package.nix                           | 4 ++--
 pkgs/by-name/re/remote-touchpad/package.nix                 | 4 ++--
 pkgs/by-name/re/renoise/package.nix                         | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                         | 4 ++--
 pkgs/by-name/ru/rustdesk-flutter/package.nix                | 4 ++--
 pkgs/by-name/ru/rustdesk/package.nix                        | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                          | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sm/smartgit/package.nix                        | 4 ++--
 pkgs/by-name/sm/smartsynchronize/package.nix                | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 6 +++---
 pkgs/by-name/so/socalabs-papu/package.nix                   | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix                 | 4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix                | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                    | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                           | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/te/tenacity/package.nix                        | 4 ++--
 pkgs/by-name/ti/time12/package.nix                          | 4 ++--
 pkgs/by-name/tl/tlaplus-toolbox/package.nix                 | 4 ++--
 pkgs/by-name/to/todesk/package.nix                          | 4 ++--
 pkgs/by-name/to/tor-browser/package.nix                     | 6 +++---
 pkgs/by-name/tr/transcribe/package.nix                      | 4 ++--
 pkgs/by-name/ud/udig/package.nix                            | 4 ++--
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/ur/urserver/package.nix                        | 4 ++--
 pkgs/by-name/va/vatprism/package.nix                        | 4 ++--
 pkgs/by-name/vi/virtualglLib/package.nix                    | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/wx/wxGTK31/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix                   | 4 ++--
 pkgs/by-name/x2/x2x/package.nix                             | 4 ++--
 pkgs/by-name/xa/xautomation/package.nix                     | 4 ++--
 pkgs/by-name/xc/xcape/package.nix                           | 4 ++--
 pkgs/by-name/xc/xclicker/package.nix                        | 4 ++--
 pkgs/by-name/xd/xdotool/package.nix                         | 4 ++--
 pkgs/by-name/xf/xfce4-clipman-plugin/package.nix            | 4 ++--
 pkgs/by-name/xf/xfce4-screenshooter/package.nix             | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                         | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                            | 4 ++--
 pkgs/by-name/xm/xmacro/package.nix                          | 4 ++--
 pkgs/by-name/xn/xnee/package.nix                            | 4 ++--
 pkgs/by-name/xp/xp-pen-g430-driver/package.nix              | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                           | 4 ++--
 pkgs/by-name/xu/xunlei-uos/package.nix                      | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix                           | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                   | 4 ++--
 pkgs/desktops/mate/mate-netbook/default.nix                 | 4 ++--
 pkgs/desktops/mate/mate-session-manager/default.nix         | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix     | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 4 ++--
 pkgs/development/python-modules/wxpython/4.2.nix            | 4 ++--
 .../os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix | 4 ++--
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix               | 4 ++--
 pkgs/tools/misc/qjoypad/default.nix                         | 4 ++--
 148 files changed, 305 insertions(+), 305 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 09c8b26fb062..308e112a8c77 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -30,7 +30,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   makeFontsConf,
   makeWrapper,
   ncurses5,
@@ -110,7 +110,7 @@ let
             libxext
             libxi
             libxrender
-            libXtst
+            libxtst
             libx11
 
             # Support multiple monitors
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 0de3fdfc28e5..3724d382ee0c 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -52,7 +52,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   makeWrapper,
   ncurses5,
   nspr,
@@ -144,7 +144,7 @@ let
             libxext
             libxi
             libxrender
-            libXtst
+            libxtst
             libsecret
 
             # No crash, but attempted to load at startup
diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
index 7185d196f7c3..b43949c12542 100644
--- a/pkgs/applications/editors/eclipse/build-eclipse.nix
+++ b/pkgs/applications/editors/eclipse/build-eclipse.nix
@@ -11,7 +11,7 @@
   glib,
   glib-networking,
   gtk,
-  libXtst,
+  libxtst,
   libsecret,
   gsettings-desktop-schemas,
   webkitgtk_4_1,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     jdk
     libx11
     libxrender
-    libXtst
+    libxtst
     libsecret
     zlib
   ]
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
           [
             glib
             gtk
-            libXtst
+            libxtst
             libsecret
           ]
           ++ lib.optional (webkitgtk_4_1 != null) webkitgtk_4_1
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 957391ff429d..a707927a54b4 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -11,7 +11,7 @@
   zlib,
   glib,
   gtk3,
-  libXtst,
+  libxtst,
   jdk,
   gsettings-desktop-schemas,
   webkitgtk_4_1 ? null, # for internal web browser
@@ -62,7 +62,7 @@ let
       jdk
       glib
       gtk
-      libXtst
+      libxtst
       gsettings-desktop-schemas
       webkitgtk_4_1
       makeWrapper
diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 5740b79c544c..2c6d63d0e918 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -12,7 +12,7 @@
   libdatrie,
   libxkbcommon,
   libepoxy,
-  libXtst,
+  libxtst,
   wrapGAppsHook3,
   makeWrapper,
   pixman,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     libdatrie
     libxkbcommon
     libepoxy
-    libXtst
+    libxtst
     pixman
     libpthread-stubs
     gtkmm3
diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
index 4539c3606639..3083af21c1da 100644
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ b/pkgs/applications/misc/goldendict-ng/default.nix
@@ -16,7 +16,7 @@
   fmt,
   bzip2,
   libiconv,
-  libXtst,
+  libxtst,
   qtbase,
   qtsvg,
   qtwebengine,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     hunspell
     xz
     lzo
-    libXtst
+    libxtst
     bzip2
     libiconv
     opencc
diff --git a/pkgs/applications/misc/goldendict/default.nix b/pkgs/applications/misc/goldendict/default.nix
index 672a300a6c2c..06cff3872060 100644
--- a/pkgs/applications/misc/goldendict/default.nix
+++ b/pkgs/applications/misc/goldendict/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  libXtst,
+  libxtst,
   libvorbis,
   hunspell,
   lzo,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     qtx11extras
-    libXtst
+    libxtst
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     bzip2
diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
index 4ee192323d5f..d7078b2be9c9 100644
--- a/pkgs/applications/misc/qMasterPassword/default.nix
+++ b/pkgs/applications/misc/qMasterPassword/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXtst,
+  libxtst,
   cmake,
   qtbase,
   qttools,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals x11Support [
     libx11
-    libXtst
+    libxtst
   ];
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
index 118ecfd7679a..5dcec2b91675 100644
--- a/pkgs/applications/misc/rescuetime/default.nix
+++ b/pkgs/applications/misc/rescuetime/default.nix
@@ -6,7 +6,7 @@
   wrapQtAppsHook,
   patchelf,
   qt5,
-  libXtst,
+  libxtst,
   libxext,
   libx11,
   libxscrnsaver,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
       --set-rpath "${
         lib.makeLibraryPath [
           qt5.qtbase
-          libXtst
+          libxtst
           libxext
           libx11
           libxscrnsaver
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index a31a841c9219..79e4a1fe3253 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -61,7 +61,7 @@
   dbus-glib,
   libxscrnsaver,
   libxcursor,
-  libXtst,
+  libxtst,
   libxshmfence,
   libGLU,
   libGL,
@@ -367,7 +367,7 @@ let
       dbus-glib
       libxscrnsaver
       libxcursor
-      libXtst
+      libxtst
       libxshmfence
       libGLU
       libGL
@@ -427,7 +427,7 @@ let
       dbus-glib
       libxscrnsaver
       libxcursor
-      libXtst
+      libxtst
       libxshmfence
       libGLU
       libGL
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 7780edc2f9d9..2186453baef9 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -9,7 +9,7 @@
   curl,
   dbus-glib,
   gtk3,
-  libXtst,
+  libxtst,
   libva,
   pciutils,
   pipewire,
@@ -92,7 +92,7 @@ stdenv.mkDerivation {
     adwaita-icon-theme
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
   runtimeDependencies = [
     curl
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index d1cab0309a90..c867158d90e1 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -42,7 +42,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxcb,
   libxshmfence,
   libgbm,
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libx11
     libxscrnsaver
-    libXtst
+    libxtst
     libxcb
     libxshmfence
     libgbm
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxi
       libxrandr
       libxrender
-      libXtst
+      libxtst
       nspr
       libxcb
       pango
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 8497b26040f8..187b1a8c1219 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -14,7 +14,7 @@
   crc32c,
   libvpx,
   libx11,
-  libXtst,
+  libxtst,
   libxcomposite,
   libxdamage,
   libxext,
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXtst
+    libxtst
     libxcomposite
     libxdamage
     libxext
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index a9956065324b..a0ee9f9c0344 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -12,7 +12,7 @@
   libx11,
   libxext,
   libxdamage,
-  libXtst,
+  libxtst,
   libsm,
   libxfixes,
   coreutils,
@@ -130,7 +130,7 @@ stdenv.mkDerivation rec {
         libx11
         libxext
         libxdamage
-        libXtst
+        libxtst
         libsm
         libxfixes
         dbus
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 120ab3c2fe9f..df6d516e1cbe 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -13,7 +13,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libinput,
   libxcb,
   libxkbcommon,
@@ -55,7 +55,7 @@ let
       libxi
       libxrandr
       libxrender
-      libXtst
+      libxtst
       libinput
       libxcb
       libxkbcommon
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index a26ab310d81a..8e25938559cb 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -99,7 +99,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxfixes,
   xdpyinfo,
   libxdmcp,
@@ -358,7 +358,7 @@ stdenv.mkDerivation (
       libxdmcp
       libxinerama
       libxrandr.dev
-      libXtst
+      libxtst
       libxfixes
     ]
     ++ lib.optional dbusSupport dbus
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 2155a92d7112..27f523a3a743 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -44,7 +44,7 @@
   libxdmcp,
   libxkbcommon,
   libxml2,
-  libXtst,
+  libxtst,
   llvmPackages,
   openexr,
   openjpeg,
@@ -152,7 +152,7 @@ stdenv.mkDerivation {
     libxdmcp
     libxkbcommon
     libxml2
-    libXtst
+    libxtst
     openexr
     openjpeg
     osm-gps-map
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index a67e3d5e12e9..d98a6c2e98c5 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -12,7 +12,7 @@
   lerc,
   libxkbcommon,
   libepoxy,
-  libXtst,
+  libxtst,
   wrapGAppsHook3,
   pixman,
   libpthread-stubs,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     lerc
     libxkbcommon
     libepoxy
-    libXtst
+    libxtst
     pixman
     libpthread-stubs
     gtkmm3
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index b1ef18d2ce60..06e85ff8ccc5 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -19,7 +19,7 @@
   dconf,
   libx11,
   libxml2,
-  libXtst,
+  libxtst,
   libxi,
   libxext,
   gnome,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libx11
     libxml2
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
-    libXtst
+    libxtst
     libxi
     # libxext is a transitive dependency of libxi
     libxext
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index de55f0e63704..9dd69e2093b0 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -41,7 +41,7 @@
   dbus,
   libepoxy,
   libxdmcp,
-  libXtst,
+  libxtst,
   libpthread-stubs,
   libsbsms_2_3_0,
   libselinux,
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libepoxy
     libxdmcp
-    libXtst
+    libxtst
     libpthread-stubs
     libxkbcommon
     libselinux
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 747ba5573a11..7104061ddd32 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -31,7 +31,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libdrm,
   libkrb5,
   libuuid,
@@ -123,7 +123,7 @@ let
     libxrandr
     libxrender
     libxshmfence
-    libXtst
+    libxtst
     libuuid
     libgbm
     nspr
diff --git a/pkgs/by-name/bu/bucklespring-libinput/package.nix b/pkgs/by-name/bu/bucklespring-libinput/package.nix
index 8bbe4f5131d3..71fb6aa0df6c 100644
--- a/pkgs/by-name/bu/bucklespring-libinput/package.nix
+++ b/pkgs/by-name/bu/bucklespring-libinput/package.nix
@@ -11,7 +11,7 @@
 
   openal,
   alure,
-  libXtst,
+  libxtst,
   libx11,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     alure
   ]
   ++ lib.optionals legacy [
-    libXtst
+    libxtst
     libx11
   ]
   ++ lib.optionals (!legacy) [ libinput ];
diff --git a/pkgs/by-name/ca/caribou/package.nix b/pkgs/by-name/ca/caribou/package.nix
index 3bdd2335ae0a..73d6edec687b 100644
--- a/pkgs/by-name/ca/caribou/package.nix
+++ b/pkgs/by-name/ca/caribou/package.nix
@@ -12,7 +12,7 @@
   python3,
   libxml2,
   libxklavier,
-  libXtst,
+  libxtst,
   gtk2,
   intltool,
   libxslt,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     dbus
     pythonEnv
     python3.pkgs.pygobject3
-    libXtst
+    libxtst
     gtk2
   ];
 
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index b1250eb64284..fac85cd36a82 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -17,7 +17,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libdatrie,
   libjack2,
   libpsl,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libdatrie
     libjack2
     libpsl
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index ffed1b1c1551..c7524b7588dc 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -16,7 +16,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libdatrie,
   libjack2,
   libpsl,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libdatrie
     libjack2
     libpsl
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index 4a0c0499050e..9c4fe470673a 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -22,7 +22,7 @@
   json-glib,
   libsecret,
   libstartup_notification,
-  libXtst,
+  libxtst,
   libxdamage,
   libgbm,
   muffin,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     json-glib
     libsecret
     libstartup_notification
-    libXtst
+    libxtst
     libxdamage
     libgbm
     muffin
diff --git a/pkgs/by-name/co/copyq/package.nix b/pkgs/by-name/co/copyq/package.nix
index bc5ba1043de7..7b486ec05bc9 100644
--- a/pkgs/by-name/co/copyq/package.nix
+++ b/pkgs/by-name/co/copyq/package.nix
@@ -7,7 +7,7 @@
   ninja,
   qt6,
   libxfixes,
-  libXtst,
+  libxtst,
   wayland,
   pkg-config,
   kdePackages,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     qt6.qttools
     qt6.qtdeclarative
     libxfixes
-    libXtst
+    libxtst
     qt6.qtwayland
     wayland
     kdePackages.kconfig
diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index 5d376f293378..dc2f55303da9 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -28,7 +28,7 @@
   libepoxy,
   dbus,
   at-spi2-core,
-  libXtst,
+  libxtst,
   gtkmm3,
 }:
 
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     dbus
     at-spi2-core
-    libXtst
+    libxtst
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index f0675031b854..630daf364b6f 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 396d05c500d1..a011c5748b29 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -70,7 +70,7 @@
   libx11,
   libxdmcp,
   libxkbcommon,
-  libXtst,
+  libxtst,
   ocl-icd,
   # Darwin only
   gtk-mac-integration,
@@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
     libx11
     libxdmcp
     libxkbcommon
-    libXtst
+    libxtst
     ocl-icd
     util-linux
   ]
diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index dde7d21c8e6e..c4deac4af9bb 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   ant,
   jdk,
-  libXtst,
+  libxtst,
   coreutils,
   gnugrep,
   zulu,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           glib
           gtk'
-          libXtst
+          libxtst
         ]
       }
 
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index fb163dbfc246..e391c3410856 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -10,7 +10,7 @@
   libportal,
   libx11,
   libxkbfile,
-  libXtst,
+  libxtst,
   libxinerama,
   libxi,
   libxrandr,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxi
     libxrandr
-    libXtst
+    libxtst
     libxkbcommon
     pugixml
     gdk-pixbuf
diff --git a/pkgs/by-name/di/diodon/package.nix b/pkgs/by-name/di/diodon/package.nix
index c65646b31a16..e487fd5d4f4b 100644
--- a/pkgs/by-name/di/diodon/package.nix
+++ b/pkgs/by-name/di/diodon/package.nix
@@ -14,7 +14,7 @@
   xvfb-run,
   libayatana-appindicator,
   libpeas,
-  libXtst,
+  libxtst,
   zeitgeist,
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libayatana-appindicator
     libpeas
-    libXtst
+    libxtst
     zeitgeist
   ];
 
diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index d698bf870a5d..1bd1223b828d 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -9,7 +9,7 @@
   lib,
   libx11,
   libxrender,
-  libXtst,
+  libxtst,
   makeDesktopItem,
   makeWrapper,
   shared-mime-info,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           glib
           gtk3
-          libXtst
+          libxtst
           webkitgtk_4_1
         ]
       } \
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     jdk
     libx11
     libxrender
-    libXtst
+    libxtst
     zlib
     shared-mime-info
     webkitgtk_4_1
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index a67d01d10575..c6fd4194603b 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -6,7 +6,7 @@
   jdk25,
   wrapGAppsHook3,
   libXxf86vm,
-  libXtst,
+  libxtst,
   libglvnd,
   glib,
   alsa-lib,
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           libXxf86vm
           glib
-          libXtst
+          libxtst
           libglvnd
           alsa-lib
           ffmpeg
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 7c694518394a..84130cbcb7aa 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcb,
   libxi,
-  libXtst,
+  libxtst,
   libnotify,
   libxkbcommon,
   libpng,
@@ -83,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals x11Support [
     libxi
-    libXtst
+    libxtst
     libx11
     libxcb
     xclip
diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index 39b24e465d3b..a76c544577bd 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxscrnsaver,
   libxext,
-  libXtst,
+  libxtst,
   libuuid,
   libsecret,
   xdg-utils,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxscrnsaver
     libxext
-    libXtst
+    libxtst
     libuuid
     libsecret
     xdg-utils
diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index 34268dcfbc02..ca24c16f02d2 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -12,7 +12,7 @@
   makeWrapper,
   electron,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libappindicator,
   libgcc,
   musl,
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   libPath = lib.makeLibraryPath [
     libxscrnsaver
-    libXtst
+    libxtst
     libappindicator
   ];
 
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index f1ae0c5f3696..11bf3af92722 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -30,7 +30,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libappindicator-gtk3,
   libcxx,
   libdbusmenu,
@@ -105,7 +105,7 @@ let
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libappindicator-gtk3
     libcxx
     libdbusmenu
@@ -153,7 +153,7 @@ stdenv.mkDerivation {
     alsa-lib
     cups
     libxdamage
-    libXtst
+    libxtst
     libdrm
     libgcrypt
     libpulseaudio
diff --git a/pkgs/by-name/fi/filtr/package.nix b/pkgs/by-name/fi/filtr/package.nix
index 6fb9cf503e54..6b3a72a9d94e 100644
--- a/pkgs/by-name/fi/filtr/package.nix
+++ b/pkgs/by-name/fi/filtr/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   writableTmpDirAsHomeHook,
 
   buildVST3 ? true,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
index 10514ec51d32..35b874442f70 100644
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
@@ -8,7 +8,7 @@
   curl,
   dbus-glib,
   gtk3,
-  libXtst,
+  libxtst,
   libva,
   pciutils,
   pipewire,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index ad0fa032be6d..97bf400bddf2 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -28,7 +28,7 @@
   libxinerama,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libXv,
   libxkbcommon,
   libxkbfile,
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libXv
     libjpeg_turbo
     libkrb5
diff --git a/pkgs/by-name/ga/gamehub/package.nix b/pkgs/by-name/ga/gamehub/package.nix
index 0cdae05284f4..c5f3ede58a80 100644
--- a/pkgs/by-name/ga/gamehub/package.nix
+++ b/pkgs/by-name/ga/gamehub/package.nix
@@ -16,7 +16,7 @@
   sqlite,
   # webkitgtk_4_0,
   libmanette,
-  libXtst,
+  libxtst,
   wrapGAppsHook3,
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libgee
     libmanette
     libsoup_2_4
-    libXtst
+    libxtst
     sqlite
     # webkitgtk_4_0
   ];
diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
index 7969c53ac3a4..cf2eb205347e 100644
--- a/pkgs/by-name/ga/gate12/package.nix
+++ b/pkgs/by-name/ga/gate12/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   writableTmpDirAsHomeHook,
 
   buildVST3 ? true,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 0b9de2ad9faf..4f39281009ae 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -36,7 +36,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libdrm,
   libgbm,
   libgnome-keyring,
@@ -118,7 +118,7 @@ let
       glib
       libxscrnsaver
       libxkbfile
-      libXtst
+      libxtst
       nss
       nspr
       cups
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 9878a4ce9d69..9ec67da5b56d 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -38,7 +38,7 @@
   libxrender,
   libxscrnsaver,
   libxshmfence,
-  libXtst,
+  libxtst,
   libgbm,
   nspr,
   nss,
@@ -148,7 +148,7 @@ let
     libxrender
     libxscrnsaver
     libxshmfence
-    libXtst
+    libxtst
     libgbm
     nspr
     nss
diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 4a4da290028d..358e27218788 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -26,7 +26,7 @@
   libthai,
   libxkbcommon,
   libxdmcp,
-  libXtst,
+  libxtst,
   pcre2,
   sqlite,
   util-linux,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     util-linux
     libxdmcp
-    libXtst
+    libxtst
     vulkan-headers
     wayland
   ];
diff --git a/pkgs/by-name/hi/hime/package.nix b/pkgs/by-name/hi/hime/package.nix
index 82e5f2e999db..adc4e2d01a51 100644
--- a/pkgs/by-name/hi/hime/package.nix
+++ b/pkgs/by-name/hi/hime/package.nix
@@ -6,7 +6,7 @@
   gtk2,
   gtk3,
   qt5,
-  libXtst,
+  libxtst,
   lib,
   libchewing,
   unixtools,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     unixtools.whereis
   ];
   buildInputs = [
-    libXtst
+    libxtst
     gtk2
     gtk3
     qt5.qtbase
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 548c51348dcd..bc8b874c38d9 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -21,7 +21,7 @@
   libxfixes,
   libxrender,
   libx11,
-  libXtst,
+  libxtst,
   libxscrnsaver,
   libxcb,
   nss,
@@ -62,7 +62,7 @@ let
     libxcb
     libxrender
     libx11
-    libXtst
+    libxtst
     libxscrnsaver
     nss
     nspr
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index 1f229bb18bdc..720a65957747 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -7,7 +7,7 @@
   libxi,
   libxmu,
   libXt,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxmu
     libXt
-    libXtst
+    libxtst
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index 9d52d592496a..b34f38cce804 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libei,
   libportal,
   openssl,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     avahi'
     libx11
     libxext
-    libXtst
+    libxtst
     libxinerama
     libxrandr
     libxdmcp
diff --git a/pkgs/by-name/it/itgmania/package.nix b/pkgs/by-name/it/itgmania/package.nix
index cbb5a65e8b50..5883d16b1bac 100644
--- a/pkgs/by-name/it/itgmania/package.nix
+++ b/pkgs/by-name/it/itgmania/package.nix
@@ -15,7 +15,7 @@
   libpulseaudio,
   libusb-compat-0_1,
   libvorbis,
-  libXtst,
+  libxtst,
   udev,
   makeWrapper,
   makeDesktopItem,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libusb-compat-0_1
     libvorbis
-    libXtst
+    libxtst
     udev
   ];
 
diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
index b32d1573ac61..e41386949f13 100644
--- a/pkgs/by-name/ja/jameica/package.nix
+++ b/pkgs/by-name/ja/jameica/package.nix
@@ -11,7 +11,7 @@
   jre,
   gtk3,
   glib,
-  libXtst,
+  libxtst,
 }:
 
 let
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gtk3
     glib
-    libXtst
+    libxtst
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index 5859102cec40..dde44cd63630 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -9,7 +9,7 @@
   libpng,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   zlib,
   electron,
 }:
@@ -37,7 +37,7 @@ buildNpmPackage rec {
     libpng
     libx11
     libxi
-    libXtst
+    libxtst
     zlib
   ];
 
diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
index 3fef559f70f5..71c8986e3be7 100644
--- a/pkgs/by-name/ju/juce/package.nix
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -25,7 +25,7 @@
   lerc,
   libxkbcommon,
   libepoxy,
-  libXtst,
+  libxtst,
   sqlite,
   fontconfig,
   versionCheckHook,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsepol
     libxdmcp
     libxkbcommon
-    libXtst
+    libxtst
   ];
 
   propagatedBuildInputs = [ fontconfig ];
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 7e1fed14bfe9..333d90f3fa09 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -16,7 +16,7 @@
 
   libxkbcommon,
   libx11,
-  libXtst,
+  libxtst,
   libxi,
   wayland,
 }:
@@ -54,7 +54,7 @@ buildNpmPackage.override { inherit nodejs; } rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libxkbcommon
     libx11
-    libXtst
+    libxtst
     libxi
     wayland
   ];
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index c311424b2ca3..3f6e3e6e7d1a 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -11,7 +11,7 @@
   curl,
   darwinMinVersionHook,
   libxi,
-  libXtst,
+  libxtst,
   libargon2,
   libusb1,
   minizip,
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     botan3
     curl
     libxi
-    libXtst
+    libxtst
     libargon2
     libsForQt5.qtbase
     libsForQt5.qtsvg
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index 9f2ecc97c5cb..50229cc3c924 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -24,7 +24,7 @@
   libxext,
   libxrandr,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libxshmfence,
 }:
 let
@@ -60,7 +60,7 @@ let
     libxext
     libxrandr
     libxscrnsaver
-    libXtst
+    libxtst
     libxshmfence
     gnome-keyring
     libgbm
diff --git a/pkgs/by-name/ke/keym/package.nix b/pkgs/by-name/ke/keym/package.nix
index 604d6208e2c6..4e9c12b4b39f 100644
--- a/pkgs/by-name/ke/keym/package.nix
+++ b/pkgs/by-name/ke/keym/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXtst,
+  libxtst,
   libxi,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     libxi
   ];
 
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index 04467f2abc20..568698e78b43 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   xorgproto,
-  libXtst,
+  libxtst,
   libxi,
   libxext,
   libxinerama,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     xorgproto
-    libXtst
+    libxtst
     libxi
     libxext
     libxinerama
diff --git a/pkgs/by-name/ke/keyspersecond/package.nix b/pkgs/by-name/ke/keyspersecond/package.nix
index 9d96246df6d2..ee44ad513137 100644
--- a/pkgs/by-name/ke/keyspersecond/package.nix
+++ b/pkgs/by-name/ke/keyspersecond/package.nix
@@ -9,7 +9,7 @@
   jre,
   libGL,
   libx11,
-  libXtst,
+  libxtst,
   libxkbcommon,
   libxcb,
   libXt,
@@ -24,7 +24,7 @@ let
     libGL
     # jnativehook dependencies
     libx11
-    libXtst
+    libxtst
     libxkbcommon
     libxcb
     libXt
diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index c18f75c5b24b..ebc51c125c9c 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -37,7 +37,7 @@
   libepoxy,
   dbus,
   at-spi2-core,
-  libXtst,
+  libxtst,
   pcre2,
   libdeflate,
 
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     dbus
     at-spi2-core
-    libXtst
+    libxtst
     pcre2
   ];
 
diff --git a/pkgs/by-name/ks/ksuperkey/package.nix b/pkgs/by-name/ks/ksuperkey/package.nix
index a0d240c6af2d..528385678b4f 100644
--- a/pkgs/by-name/ks/ksuperkey/package.nix
+++ b/pkgs/by-name/ks/ksuperkey/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXtst,
+  libxtst,
   pkg-config,
   xorgproto,
   libxi,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
   ];
diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
index 2e830e935b2e..97acca9f355b 100644
--- a/pkgs/by-name/la/lan-mouse/package.nix
+++ b/pkgs/by-name/la/lan-mouse/package.nix
@@ -7,7 +7,7 @@
   gtk4,
   libadwaita,
   libx11,
-  libXtst,
+  libxtst,
   pkg-config,
   wrapGAppsHook4,
 }:
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     gtk4
     libadwaita
     libx11
-    libXtst
+    libxtst
   ];
 
   cargoHash = "sha256-+UXRBYfbkb114mwDGj36oG5ZT3TQtcEzsbyZvtWTMxM=";
diff --git a/pkgs/by-name/li/libfakekey/package.nix b/pkgs/by-name/li/libfakekey/package.nix
index bad7e6e5a174..0f4d564ce059 100644
--- a/pkgs/by-name/li/libfakekey/package.nix
+++ b/pkgs/by-name/li/libfakekey/package.nix
@@ -7,7 +7,7 @@
   libtool,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   pkg-config,
   xorgproto,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxi
-    libXtst
+    libxtst
     xorgproto
   ];
 
diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 16856faf3ed8..f8f1bdc5adb5 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -9,7 +9,7 @@
   curl,
   dbus-glib,
   gtk3,
-  libXtst,
+  libxtst,
   libva,
   pciutils,
   pipewire,
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     adwaita-icon-theme
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index 644bec4a82a4..a657dbf416ca 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libx11,
   libxext,
-  libXtst,
+  libxtst,
   libxrender,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libx11
     libxext
-    libXtst
+    libxtst
     libxrender
   ];
 
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 833174a1fb78..8d777aa030af 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -38,7 +38,7 @@
   libxrender,
   libxscrnsaver,
   libxshmfence,
-  libXtst,
+  libxtst,
   libgbm,
   nspr,
   nss,
@@ -135,7 +135,7 @@ let
     libxrender
     libxscrnsaver
     libxshmfence
-    libXtst
+    libxtst
     libgbm
     nspr
     nss
diff --git a/pkgs/by-name/mi/mid2key/package.nix b/pkgs/by-name/mi/mid2key/package.nix
index 2b36252d7e4d..619d21e91625 100644
--- a/pkgs/by-name/mi/mid2key/package.nix
+++ b/pkgs/by-name/mi/mid2key/package.nix
@@ -5,7 +5,7 @@
   alsa-lib,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   xorgproto,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libxi
-    libXtst
+    libxtst
     xorgproto
   ];
 
diff --git a/pkgs/by-name/mo/mouse-actions-gui/package.nix b/pkgs/by-name/mo/mouse-actions-gui/package.nix
index ed2e60f79afb..0c284d120cce 100644
--- a/pkgs/by-name/mo/mouse-actions-gui/package.nix
+++ b/pkgs/by-name/mo/mouse-actions-gui/package.nix
@@ -11,7 +11,7 @@
 
   pkg-config,
   wrapGAppsHook3,
-  libXtst,
+  libxtst,
   libevdev,
   udevCheckHook,
   gtk3,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     # Base deps
-    libXtst
+    libxtst
     libevdev
 
     # Tauri deps
diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
index 9c506da79844..8bad10e3929a 100644
--- a/pkgs/by-name/mo/mouse-actions/package.nix
+++ b/pkgs/by-name/mo/mouse-actions/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   libevdev,
   udevCheckHook,
 }:
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     libx11
     libxi
-    libXtst
+    libxtst
     libevdev
   ];
 
diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index f5cd66d97c2e..ced42dbf9e84 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -24,7 +24,7 @@
   libxcvt,
   libxdamage,
   libxkbcommon,
-  libXtst,
+  libxtst,
   mesa-gl-headers,
   meson,
   ninja,
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     # required for pkg-config to detect muffin-clutter
     json-glib
-    libXtst
+    libxtst
     graphene
     mesa-gl-headers
   ];
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 923f8acddb54..22f9dc95f14c 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -25,7 +25,7 @@
   libxext,
   libxrender,
   libXt,
-  libXtst,
+  libxtst,
   libgbm,
   pango,
   pciutils,
@@ -77,7 +77,7 @@ let
       libxext
       libxrender
       libXt
-      libXtst
+      libxtst
       libgbm
       pango
       pciutils
@@ -149,7 +149,7 @@ stdenv.mkDerivation rec {
     gtk3
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   # Firefox uses "relrhack" to manually process relocations from a fixed offset
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index b50e44850bc4..c7e82ef4e7a6 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -26,7 +26,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXtst,
+  libxtst,
   libxkbfile,
   xkeyboard_config,
   libxkbcommon,
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxi
-    libXtst
+    libxtst
     libxkbfile
     xkeyboard_config
     libxkbcommon
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 8a4efa2ecc1f..31a93fe6ce18 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -6,7 +6,7 @@
   libxext,
   libx11,
   libxrender,
-  libXtst,
+  libxtst,
   libxi,
   freetype,
   alsa-lib,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libx11
     libxrender
-    libXtst
+    libxtst
     libxi
     freetype
     alsa-lib
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 8c564f785672..8d0823306974 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -22,7 +22,7 @@
   libxi,
   libxrender,
   libxrandr,
-  libXtst,
+  libxtst,
   libxcrypt,
   libxml2,
   pkg-config,
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrender
     libxrandr
-    libXtst
+    libxtst
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index d8521cfc1268..eb30117219fe 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -15,7 +15,7 @@
 
   gtk2,
   gtk3,
-  libXtst,
+  libxtst,
   libXxf86vm,
   glib,
   alsa-lib,
@@ -107,7 +107,7 @@ stdenv.mkDerivation {
   buildInputs = [
     gtk2
     gtk3
-    libXtst
+    libxtst
     libXxf86vm
     glib
     alsa-lib
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index e1881da9b61f..dad6332508d3 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -16,7 +16,7 @@
   libxrender,
   libxrandr,
   libxdmcp,
-  libXtst,
+  libxtst,
   xvfb,
   freetype,
   fontconfig,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrender
     libxrandr
     libxdmcp
-    libXtst
+    libxtst
     xvfb
     libjack2
     expat
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index c899fd92e6d9..368b21b753d5 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   ladspaH,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     ladspaH
   ];
 
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index e6e8147cab87..027e03d335e7 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -24,7 +24,7 @@
   libxext,
   libxfixes,
   libxrender,
-  libXtst,
+  libxtst,
   libxscrnsaver,
   nss,
   nspr,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxrender
-    libXtst
+    libxtst
     libxscrnsaver
     nss
     nspr
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index d9c7a3cf3e37..b1e62094171f 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -28,7 +28,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libnghttp2,
   libudev0-shim,
   libxcb,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libxcb
     nspr
     nss
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 54d1c0d17760..4e1fae54e7f6 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -27,7 +27,7 @@
   libxrandr,
   libxrender,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libdrm,
   libgbm,
   libGL,
@@ -136,7 +136,7 @@ stdenv.mkDerivation {
           libxrender
           libxscrnsaver
           libxkbcommon
-          libXtst
+          libxtst
           nspr
           nss
           pango
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 84f22ae9aa68..5f4bff2fcb04 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -34,7 +34,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxcb,
   libxshmfence,
   libgbm,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libx11
     libxscrnsaver
-    libXtst
+    libxtst
     libxcb
     libxshmfence
     libgbm
@@ -111,7 +111,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     nspr
     nss
     libxcb
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 2b7baf83dcbc..0990e262630a 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libxi,
   libXt,
-  libXtst,
+  libxtst,
   xercesc,
   qrencode,
   libuuid,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libXt
-    libXtst
+    libxtst
     libuuid
     libyubikey
     yubikey-personalization
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index 3b19e3bb753a..834d2ab4416a 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   writableTmpDirAsHomeHook,
 
   buildVST3 ? true,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index c8844b4d7da0..cdd58157cd3a 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -11,7 +11,7 @@
   libxpm,
   libxrandr,
   libXt,
-  libXtst,
+  libxtst,
   perl,
   pkg-config,
   readline,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxpm
     libxrandr
     libXt
-    libXtst
+    libxtst
     perl
     readline
     xorgproto
diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
index 43d1b673cc48..bf1a80125869 100644
--- a/pkgs/by-name/re/reevr/package.nix
+++ b/pkgs/by-name/re/reevr/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   writableTmpDirAsHomeHook,
 
   buildVST3 ? true,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index 7512b57f8d7b..f5121c582b85 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -5,7 +5,7 @@
   libxi,
   libxrandr,
   libXt,
-  libXtst,
+  libxtst,
 }:
 
 buildGoModule rec {
@@ -23,7 +23,7 @@ buildGoModule rec {
     libxi
     libxrandr
     libXt
-    libXtst
+    libxtst
   ];
   tags = [ "portal,x11" ];
 
diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index bc083dab3e34..7121f1e8d676 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   mpg123,
   pipewire,
   releasePath ? null,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     pipewire
   ];
 
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 23c856d8d2f2..775f412f3206 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -22,7 +22,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libdrm,
   libpulseaudio,
   libxcb,
@@ -67,7 +67,7 @@ let
     libxscrnsaver
     libxcursor
     libxrender
-    libXtst
+    libxtst
     libpulseaudio
     udev
   ];
diff --git a/pkgs/by-name/ro/roxterm/package.nix b/pkgs/by-name/ro/roxterm/package.nix
index 91b4a14716db..da20b9958e2f 100644
--- a/pkgs/by-name/ro/roxterm/package.nix
+++ b/pkgs/by-name/ro/roxterm/package.nix
@@ -10,7 +10,7 @@
   harfbuzz,
   lib,
   libxdmcp,
-  libXtst,
+  libxtst,
   libepoxy,
   libpthread-stubs,
   libselinux,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     harfbuzz
     libxdmcp
-    libXtst
+    libxtst
     libepoxy
     libpthread-stubs
     libselinux
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 8a4c00874b38..05989c11182b 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -8,7 +8,7 @@
   ffmpeg_7,
   gst_all_1,
   fuse3,
-  libXtst,
+  libxtst,
   libaom,
   libopus,
   libpulseaudio,
@@ -127,7 +127,7 @@ flutter329.buildFlutterApplication rec {
     fuse3
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
-    libXtst
+    libxtst
     libaom
     libopus
     libpulseaudio
diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index e523a6cfa9ed..040606c31e4d 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -16,7 +16,7 @@
   libgit2,
   libpulseaudio,
   libsodium,
-  libXtst,
+  libxtst,
   libvpx,
   libyuv,
   libopus,
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
     libpulseaudio
     libsodium
-    libXtst
+    libxtst
     libvpx
     libyuv
     libopus
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index 968dbd1a934f..677a28140ec8 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -11,7 +11,7 @@
   libxcrypt,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   librep,
   makeWrapper,
   pango,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     librep
     pango
     rep-gtk
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 4e3a89eb1fea..ec1fff454bf5 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 8e303064ce28..d020f58a6e34 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -33,7 +33,7 @@
   libxext,
   libxfixes,
   libxrender,
-  libXtst,
+  libxtst,
   libxscrnsaver,
   nss,
   nspr,
@@ -178,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libappindicator-gtk3
     libpulseaudio
     libnotify
diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 85c153ae6c17..3de1113f331e 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -8,7 +8,7 @@
   glib,
   adwaita-icon-theme,
   wrapGAppsHook3,
-  libXtst,
+  libxtst,
   which,
 }:
 let
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           gtk3
           glib
-          libXtst
+          libxtst
         ]
       } \
       --prefix SMARTGIT_JAVA_HOME : ${jre} \
diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
index 0b6fa30fc3a5..e0042ada9cbd 100644
--- a/pkgs/by-name/sm/smartsynchronize/package.nix
+++ b/pkgs/by-name/sm/smartsynchronize/package.nix
@@ -8,7 +8,7 @@
   glib,
   adwaita-icon-theme,
   wrapGAppsHook3,
-  libXtst,
+  libxtst,
   which,
 }:
 let
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           gtk3
           glib
-          libXtst
+          libxtst
         ]
       } \
       --prefix JAVA_HOME : ${jre} \
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index a5b1d1bcc58a..261f486f0727 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -29,7 +29,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxcb,
   libxshmfence,
   pango,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libx11
     libxscrnsaver
-    libXtst
+    libxtst
     libxcb
     libxshmfence
     libgbm
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     nspr
     nss
     libxcb
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index f5fd58107f30..b65f96418d21 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index 16797134372c..d7cbbcba8998 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 16e8a36824e7..85fed2b6f135 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -79,7 +79,7 @@ stdenv.mkDerivation {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index c522565b56fa..d1f7e6501f43 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 9aad04b1c49d..1cfee22d3f74 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxi,
   libxinerama,
-  libXtst,
+  libxtst,
   layout ? "mobile-intl",
   conf ? null,
   patches ? [ ],
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxi
     libxinerama
-    libXtst
+    libxtst
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index d3474dbfc306..37e95f1340e1 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -18,7 +18,7 @@
   libx11,
   libxkbfile,
   libxi,
-  libXtst,
+  libxtst,
   libxrandr,
   libxinerama,
   xkeyboard-config,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxi
-    libXtst
+    libxtst
     libxrandr
     libxinerama
     libxkbfile
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 8b4fd2152412..be4b431566fc 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -40,7 +40,7 @@
   dbus,
   libepoxy,
   libxdmcp,
-  libXtst,
+  libxtst,
   libpthread-stubs,
   libselinux,
   libsepol,
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libepoxy
     libxdmcp
-    libXtst
+    libxtst
     libpthread-stubs
     libxkbcommon
     libselinux
diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
index 8a3a72d1ae16..d8de9cb1b581 100644
--- a/pkgs/by-name/ti/time12/package.nix
+++ b/pkgs/by-name/ti/time12/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   writableTmpDirAsHomeHook,
 
   buildVST3 ? true,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/tl/tlaplus-toolbox/package.nix b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
index 35fe2d8ab99d..91c37dbb1f8a 100644
--- a/pkgs/by-name/tl/tlaplus-toolbox/package.nix
+++ b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
@@ -5,7 +5,7 @@
   makeDesktopItem,
   stdenv,
   gtk3,
-  libXtst,
+  libxtst,
   glib,
   zlib,
   wrapGAppsHook3,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           gtk3
-          libXtst
+          libxtst
           glib
           zlib
         ]
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 8a880c98440a..f626c0a36c4b 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -25,7 +25,7 @@
   libxcomposite,
   libxdamage,
   libxfixes,
-  libXtst,
+  libxtst,
   nss,
   libXxf86vm,
   gtk3,
@@ -95,7 +95,7 @@ buildFHSEnv {
     libxcomposite
     libxdamage
     libxfixes
-    libXtst
+    libxtst
     nss
     libXxf86vm
     gtk3
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index b578aac8f2a8..7b5eb792addb 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -25,7 +25,7 @@
   libxext,
   libxrender,
   libXt,
-  libXtst,
+  libxtst,
   libgbm,
   pango,
   pciutils,
@@ -82,7 +82,7 @@ let
       libxext
       libxrender
       libXt
-      libXtst
+      libxtst
       libgbm
       pango
       pciutils
@@ -162,7 +162,7 @@ stdenv.mkDerivation rec {
     gtk3
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   # Firefox uses "relrhack" to manually process relocations from a fixed offset
diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index 28c7aeb0c4bb..c891adb4768e 100644
--- a/pkgs/by-name/tr/transcribe/package.nix
+++ b/pkgs/by-name/tr/transcribe/package.nix
@@ -15,7 +15,7 @@
   gtk3,
   libsm,
   libx11,
-  libXtst,
+  libxtst,
   libpng12,
   pango,
   zlib,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
       gdk-pixbuf
       alsa-lib
       libx11
-      libXtst
+      libxtst
       libsm
       libpng12
       gstreamer
diff --git a/pkgs/by-name/ud/udig/package.nix b/pkgs/by-name/ud/udig/package.nix
index 11986834ee11..08ed305dd5fe 100644
--- a/pkgs/by-name/ud/udig/package.nix
+++ b/pkgs/by-name/ud/udig/package.nix
@@ -5,7 +5,7 @@
   unzip,
   makeWrapper,
   jre8,
-  libXtst,
+  libxtst,
   gdal,
 }:
 let
@@ -58,7 +58,7 @@ let
         --prefix PATH : ${jre8}/bin \
         --prefix LD_LIBRARY_PATH : ${
           lib.makeLibraryPath [
-            libXtst
+            libxtst
             gdal
           ]
         }
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 83e61959e757..1c2611612547 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -34,7 +34,7 @@
   libxrandr,
   libxrender,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libgbm,
   nspr,
   nss,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxrandr
     libxrender
     libxscrnsaver
-    libXtst
+    libxtst
     libgbm
     nspr
     nss
diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
index 1fe3913ac60a..0fbeb6c3b387 100644
--- a/pkgs/by-name/ur/urserver/package.nix
+++ b/pkgs/by-name/ur/urserver/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   bluez,
   libx11,
-  libXtst,
+  libxtst,
   makeWrapper,
   versionCheckHook,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation (
       wrapProgram $out/bin/urserver --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libx11
-          libXtst
+          libxtst
           bluez
         ]
       }"
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 410d2f4c8747..0f3394989627 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libxrandr,
   libXxf86vm,
-  libXtst,
+  libxtst,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -28,7 +28,7 @@ let
     libxi
     libxrandr
     libXxf86vm
-    libXtst
+    libxtst
     fontconfig
   ];
   jdkWithFX = jdk.override { enableJavaFX = true; };
diff --git a/pkgs/by-name/vi/virtualglLib/package.nix b/pkgs/by-name/vi/virtualglLib/package.nix
index 9ffad7de7a07..c277e9d7fece 100644
--- a/pkgs/by-name/vi/virtualglLib/package.nix
+++ b/pkgs/by-name/vi/virtualglLib/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libGLU,
   libXv,
-  libXtst,
+  libxtst,
   libxi,
   libjpeg_turbo,
   fltk_1_3,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libGLU
     fltk_1_3
     libXv
-    libXtst
+    libxtst
     libxi
     libxcb-keysyms
     opencl-headers
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 83c9469715e6..314cfe566465 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -17,7 +17,7 @@
   libxscrnsaver,
   libxcomposite,
   libxdamage,
-  libXtst,
+  libxtst,
   libxrandr,
   alsa-lib,
   dbus,
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
     libxscrnsaver
     libxcomposite
     libxdamage
-    libXtst
+    libxtst
     libxrandr
     atk
     at-spi2-atk
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 1f23c726d7f1..2fff926f9ce7 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -12,7 +12,7 @@
   libxinerama,
   libxft,
   libxfixes,
-  libXtst,
+  libxtst,
   libx11,
   libxext,
 }:
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxinerama
       libxft
       libxfixes
-      libXtst
+      libxtst
       libx11
       libxext
     ];
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index b0542e964481..aa6bdf928fc4 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -42,7 +42,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxshmfence,
   libxcb-util,
   libxcb-image,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libxshmfence
     libxcb-util
     libxcb-image
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 394c59c5b9ce..730c297d0f04 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -13,7 +13,7 @@
   libice,
   libsm,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   gobject-introspection,
   glib,
   glibmm,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libice
     libsm
     libxscrnsaver
-    libXtst
+    libxtst
     glib
     glibmm
     gtkmm3
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index fb45867e40f7..db4bd8eac442 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -9,7 +9,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   pkg-config,
   xorgproto,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     xorgproto
   ]
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 13fb6c965cdb..8e7dd0ac1519 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   libnotify,
   libpng,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     libnotify # wxNotificationMessage backend
     libsecret # wxSecretStore backend
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 0845f39d3e09..df831e408165 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   libnotify,
   libpng,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     libnotify # wxNotificationMessage backend
     libsecret # wxSecretStore backend
diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index ef1106953510..51466f358818 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   libx11,
-  libXtst,
+  libxtst,
   libxext,
   fetchFromGitHub,
   autoreconfHook,
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     libxext
     libxi
   ];
diff --git a/pkgs/by-name/xa/xautomation/package.nix b/pkgs/by-name/xa/xautomation/package.nix
index 7f2338105768..682e8b41fc94 100644
--- a/pkgs/by-name/xa/xautomation/package.nix
+++ b/pkgs/by-name/xa/xautomation/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxext,
   libxi,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxi
-    libXtst
+    libxtst
   ];
 
   meta = {
diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index c7262f88b4b6..b13d3d4e7779 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXtst,
+  libxtst,
   xorgproto,
   libxi,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
   ];
diff --git a/pkgs/by-name/xc/xclicker/package.nix b/pkgs/by-name/xc/xclicker/package.nix
index 2a1e05350083..85281bd0d8c9 100644
--- a/pkgs/by-name/xc/xclicker/package.nix
+++ b/pkgs/by-name/xc/xclicker/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   wrapGAppsHook3,
   gtk3,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libXtst
+    libxtst
   ];
 
   mesonBuildType = "release";
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 906902c6ae06..818556389ec1 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   perl,
-  libXtst,
+  libxtst,
   xorgproto,
   libxi,
   libxinerama,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
     libxinerama
diff --git a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
index fb495803d2cb..e00f688648c7 100644
--- a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
@@ -11,7 +11,7 @@
   glib,
   gtk3,
   libx11,
-  libXtst,
+  libxtst,
   libxfce4ui,
   libxfce4util,
   qrencode,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libx11
-    libXtst
+    libxtst
     libxfce4ui
     libxfce4util
     qrencode
diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
index 8a4cf832b49a..c6165a7fc7d5 100644
--- a/pkgs/by-name/xf/xfce4-screenshooter/package.nix
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -15,7 +15,7 @@
   libx11,
   libxext,
   libxfixes,
-  libXtst,
+  libxtst,
   libxfce4ui,
   libxfce4util,
   wayland,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxfixes
-    libXtst
+    libxtst
     libxfce4ui
     libxfce4util
     wayland
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index f47901b93d75..5071a36e4c38 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -7,7 +7,7 @@
   libxft,
   libxi,
   libxinerama,
-  libXtst,
+  libxtst,
   libXv,
   libXxf86vm,
   libjpeg,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxi
     libxinerama
-    libXtst
+    libxtst
     libXv
     libXxf86vm
     libjpeg
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 6a2bfa3c2af7..d30c265223d2 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -9,7 +9,7 @@
   xinput,
   libxi,
   libxext,
-  libXtst,
+  libxtst,
   libxpm,
   libx11,
   autoreconfHook,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     libxrender
     libxft
     libxext
-    libXtst
+    libxtst
     libxpm
     libx11
     libxi
diff --git a/pkgs/by-name/xm/xmacro/package.nix b/pkgs/by-name/xm/xmacro/package.nix
index 6c7f5dcf46f5..edd56237b680 100644
--- a/pkgs/by-name/xm/xmacro/package.nix
+++ b/pkgs/by-name/xm/xmacro/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXtst,
+  libxtst,
   xorgproto,
   libxi,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
   ];
diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index 6212bc11b858..09ced2d262a8 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxext,
   libxi,
-  libXtst,
+  libxtst,
   texinfo,
   xorgproto,
 }:
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxi
-    libXtst
+    libxtst
     texinfo
     xorgproto
   ];
diff --git a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
index 8abdc0fc3b89..bb745306080a 100644
--- a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
+++ b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   libusb1,
   libx11,
-  libXtst,
+  libxtst,
   qt5,
   libglvnd,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libusb1
     libx11
-    libXtst
+    libxtst
     qt5.qtbase
     libglvnd
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index b592810c2ad0..6c4e59c6b058 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -20,7 +20,7 @@
   libxcursor,
   libxi,
   libxrender,
-  libXtst,
+  libxtst,
   libXxf86vm,
   util-linux,
   socat,
@@ -80,7 +80,7 @@ stdenvNoCC.mkDerivation rec {
     libxcursor
     libxi
     libxrender
-    libXtst
+    libxtst
     libXxf86vm
     util-linux
     socat
diff --git a/pkgs/by-name/xu/xunlei-uos/package.nix b/pkgs/by-name/xu/xunlei-uos/package.nix
index a25ba1626a25..d7b010ca453d 100644
--- a/pkgs/by-name/xu/xunlei-uos/package.nix
+++ b/pkgs/by-name/xu/xunlei-uos/package.nix
@@ -11,7 +11,7 @@
   gtk2,
   alsa-lib,
   dbus-glib,
-  libXtst,
+  libxtst,
   libxdamage,
   libxscrnsaver,
 }:
@@ -46,7 +46,7 @@ let
       gtk2
       alsa-lib
       dbus-glib
-      libXtst
+      libxtst
       libxdamage
       libxscrnsaver
     ];
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index bfad29669082..48b887c6f5aa 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libXt,
   libxaw,
-  libXtst,
+  libxtst,
   libxi,
   libxpm,
   pkg-config,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libXt
     libxaw
-    libXtst
+    libxtst
     xorgproto
     libxi
     Xaw3d
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index f6c9b21750ab..04a62049fd8d 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -11,7 +11,7 @@
   layer-shell-qt,
   libxdamage,
   libxdmcp,
-  libXtst,
+  libxtst,
   libdbusmenu,
   liblxqt,
   libpthread-stubs,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     layer-shell-qt
     libxdamage
     libxdmcp
-    libXtst
+    libxtst
     libdbusmenu
     liblxqt
     libpthread-stubs
diff --git a/pkgs/desktops/mate/mate-netbook/default.nix b/pkgs/desktops/mate/mate-netbook/default.nix
index 61e8b2a2b9a5..19d330f53c6c 100644
--- a/pkgs/desktops/mate/mate-netbook/default.nix
+++ b/pkgs/desktops/mate/mate-netbook/default.nix
@@ -7,7 +7,7 @@
   gtk3,
   libwnck,
   libfakekey,
-  libXtst,
+  libxtst,
   mate,
   wrapGAppsHook3,
   gitUpdater,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libwnck
     libfakekey
-    libXtst
+    libxtst
     mate.mate-panel
   ];
 
diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
index 06eed5cb86e9..ce3705193afb 100644
--- a/pkgs/desktops/mate/mate-session-manager/default.nix
+++ b/pkgs/desktops/mate/mate-session-manager/default.nix
@@ -8,7 +8,7 @@
   dbus-glib,
   systemd,
   libsm,
-  libXtst,
+  libxtst,
   glib,
   gtk3,
   libepoxy,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-glib
     systemd
     libsm
-    libXtst
+    libxtst
     gtk3
     mate-desktop
     mate-screensaver # for gsm_manager_init
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index a0246058b2d2..c24e427b5894 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -33,7 +33,7 @@
   libice,
   libxext,
   libxrender,
-  libXtst,
+  libxtst,
   libXt,
   libxi,
   libxinerama,
@@ -280,7 +280,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libxext
     libxrender
-    libXtst
+    libxtst
     libXt
     libxi
     libxinerama
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index af8807f086d3..7e59defa4f05 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -28,7 +28,7 @@
   libxcursor,
   libxscrnsaver,
   libxrandr,
-  libXtst,
+  libxtst,
   fontconfig,
   freetype,
   harfbuzz,
@@ -386,7 +386,7 @@ qtModule (
       libxcursor
       libxrandr
       libpciaccess
-      libXtst
+      libxtst
       libxcomposite
       libxdamage
       libdrm
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 7193f8127557..ac01102f18b2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxscrnsaver,
   libxrandr,
-  libXtst,
+  libxtst,
   libxshmfence,
   libxi,
   cups,
@@ -264,7 +264,7 @@ qtModule {
     libxcursor
     libxrandr
     libpciaccess
-    libXtst
+    libxtst
     libxcomposite
     libxdamage
     libdrm
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index c8f0cfe65792..3eb8ec17b533 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -27,7 +27,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   libglvnd,
   libgbm,
@@ -104,7 +104,7 @@ buildPythonPackage rec {
     libGLU
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     libglvnd
     libgbm
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
index 134463a915e2..05c4bfee3ce4 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -10,7 +10,7 @@
   wrapQtAppsHook,
   autoPatchelfHook,
   libx11,
-  libXtst,
+  libxtst,
   libxi,
   libxrandr,
   libxinerama,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libusb1
     libx11
-    libXtst
+    libxtst
     libxi
     libxrandr
     libxinerama
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
index 3ed12a347bfc..25fde5ca0b40 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
@@ -22,7 +22,7 @@
   libepoxy,
   dbus,
   at-spi2-core,
-  libXtst,
+  libxtst,
   withGTK2 ? false,
 }:
 
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     libepoxy
     dbus
     at-spi2-core
-    libXtst
+    libxtst
   ]
   ++ lib.optional withGTK2 gtk2;
 
diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
index b8ae01e324e1..917aef1ce2bb 100644
--- a/pkgs/tools/misc/qjoypad/default.nix
+++ b/pkgs/tools/misc/qjoypad/default.nix
@@ -7,7 +7,7 @@
   qttools,
   wrapQtAppsHook,
   libx11,
-  libXtst,
+  libxtst,
   qtbase,
   qtx11extras,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     qtbase
     qtx11extras
   ];
