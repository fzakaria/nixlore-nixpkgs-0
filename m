From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] treewide: rename all references to xorg.libXScrnSaver to libxscrnsaver
Date: Sat, 10 Jan 2026 21:52:39 +0000
Message-ID: <478832.patch.e73292ec5189@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/e73292ec5189427802d051014e6f5e8fc814481b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/vscode/generic.nix                | 4 ++--
 pkgs/applications/misc/kemai/default.nix                    | 4 ++--
 pkgs/applications/misc/rescuetime/default.nix               | 4 ++--
 pkgs/applications/networking/browsers/chromium/common.nix   | 6 +++---
 pkgs/applications/networking/browsers/firefox/wrapper.nix   | 3 ++-
 .../networking/instant-messengers/discord/linux.nix         | 6 +++---
 .../networking/instant-messengers/franz/generic.nix         | 3 ++-
 .../networking/instant-messengers/pidgin/default.nix        | 4 ++--
 .../networking/instant-messengers/profanity/default.nix     | 4 ++--
 .../networking/instant-messengers/psi-plus/default.nix      | 4 ++--
 .../networking/instant-messengers/psi/default.nix           | 4 ++--
 .../networking/instant-messengers/ripcord/default.nix       | 3 ++-
 .../networking/instant-messengers/vacuum/default.nix        | 4 ++--
 pkgs/applications/networking/p2p/retroshare/default.nix     | 4 ++--
 .../networking/remote/citrix-workspace/generic.nix          | 5 +++--
 pkgs/applications/video/kaffeine/default.nix                | 4 ++--
 pkgs/applications/video/mplayer/default.nix                 | 4 ++--
 .../obs-studio/plugins/advanced-scene-switcher/default.nix  | 4 ++--
 pkgs/applications/video/streamlink-twitch-gui/bin.nix       | 3 ++-
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/by-name/an/anarch/package.nix                          | 4 ++--
 pkgs/by-name/ap/apotris/package.nix                         | 4 ++--
 pkgs/by-name/ap/appgate-sdp/package.nix                     | 3 ++-
 pkgs/by-name/ar/argyllcms/package.nix                       | 4 ++--
 pkgs/by-name/av/avocode/package.nix                         | 3 ++-
 pkgs/by-name/be/bespokesynth/package.nix                    | 6 +++---
 pkgs/by-name/bl/bloodhound/package.nix                      | 3 ++-
 pkgs/by-name/bo/boinc/package.nix                           | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ce/celestegame/package.nix                     | 2 +-
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix              | 4 ++--
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix              | 3 ++-
 pkgs/by-name/cl/clonehero/package.nix                       | 4 ++--
 pkgs/by-name/da/daggerfall-unity/package.nix                | 4 ++--
 pkgs/by-name/du/dunst/package.nix                           | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix                  | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix                 | 2 +-
 pkgs/by-name/en/enpass/package.nix                          | 3 ++-
 pkgs/by-name/eu/eudic/package.nix                           | 4 ++--
 pkgs/by-name/ev/everspace/package.nix                       | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                          | 3 ++-
 pkgs/by-name/fa/fastmail-desktop/linux.nix                  | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                          | 4 ++--
 pkgs/by-name/fi/firefoxpwa/package.nix                      | 4 ++--
 pkgs/by-name/fu/furtherance/package.nix                     | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/go/gorilla-bin/package.nix                     | 4 ++--
 pkgs/by-name/ha/hakuneko/package.nix                        | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/ji/jitsi/package.nix                           | 3 ++-
 pkgs/by-name/ke/keeweb/package.nix                          | 4 ++--
 pkgs/by-name/le/legends-of-equestria/package.nix            | 4 ++--
 pkgs/by-name/li/lightlocker/package.nix                     | 4 ++--
 pkgs/by-name/li/lightum/package.nix                         | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix            | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/ma/mailspring/linux.nix                        | 3 ++-
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix                 | 3 ++-
 pkgs/by-name/mp/mpv-unwrapped/package.nix                   | 4 ++--
 pkgs/by-name/mu/mullvad-vpn/package.nix                     | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                        | 3 ++-
 pkgs/by-name/nz/nzportable/fteqw.nix                        | 3 ++-
 pkgs/by-name/om/omnissa-horizon-client/package.nix          | 2 +-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix       | 3 ++-
 pkgs/by-name/pe/pencil/package.nix                          | 3 ++-
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 6 +++---
 pkgs/by-name/qq/qqmusic/package.nix                         | 3 ++-
 pkgs/by-name/qt/qtox/package.nix                            | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix              | 2 +-
 pkgs/by-name/re/react-native-debugger/package.nix           | 3 ++-
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                  | 2 +-
 pkgs/by-name/sd/sdl3/package.nix                            | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                             | 3 ++-
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 6 +++---
 pkgs/by-name/sp/spotify/linux.nix                           | 3 ++-
 pkgs/by-name/te/teamspeak6-client/package.nix               | 3 ++-
 pkgs/by-name/te/tetrd/package.nix                           | 3 ++-
 pkgs/by-name/tr/trillian-im/package.nix                     | 4 ++--
 pkgs/by-name/un/unityhub/package.nix                        | 2 +-
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/vi/viber/package.nix                           | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vk/vk-messenger/package.nix                    | 3 ++-
 pkgs/by-name/vm/vmware-workstation/package.nix              | 3 ++-
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/wi/wired/package.nix                           | 4 ++--
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/xa/xautolock/package.nix                       | 4 ++--
 pkgs/by-name/xf/xfce4-screensaver/package.nix               | 4 ++--
 pkgs/by-name/xi/xidlehook/package.nix                       | 4 ++--
 pkgs/by-name/xp/xprintidle-ng/package.nix                   | 4 ++--
 pkgs/by-name/xp/xprintidle/package.nix                      | 4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix                     | 4 ++--
 pkgs/by-name/xs/xssproxy/package.nix                        | 4 ++--
 pkgs/by-name/xs/xssstate/package.nix                        | 4 ++--
 pkgs/by-name/xu/xunlei-uos/package.nix                      | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                            | 4 ++--
 pkgs/desktops/enlightenment/efl/default.nix                 | 3 ++-
 pkgs/desktops/lxqt/liblxqt/default.nix                      | 4 ++--
 pkgs/desktops/lxqt/lxqt-config/default.nix                  | 4 ++--
 pkgs/desktops/mate/mate-screensaver/default.nix             | 4 ++--
 pkgs/development/interpreters/python/conda/default.nix      | 2 +-
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix     | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 4 ++--
 pkgs/development/tools/nwjs/default.nix                     | 3 ++-
 pkgs/games/fteqw/default.nix                                | 4 ++--
 pkgs/kde/frameworks/kidletime/default.nix                   | 4 ++--
 pkgs/tools/security/keybase/gui.nix                         | 3 ++-
 pkgs/top-level/perl-packages.nix                            | 4 ++--
 121 files changed, 238 insertions(+), 203 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 0eb7082b779f..381034fa33a3 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -7,7 +7,7 @@
   makeDesktopItem,
   unzip,
   libsecret,
-  libXScrnSaver,
+  libxscrnsaver,
   libxshmfence,
   buildPackages,
   at-spi2-atk,
@@ -232,7 +232,7 @@ stdenv.mkDerivation (
 
     buildInputs = [
       libsecret
-      libXScrnSaver
+      libxscrnsaver
       libxshmfence
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
index 7ca6353aa9fc..7f3374ac0860 100644
--- a/pkgs/applications/misc/kemai/default.nix
+++ b/pkgs/applications/misc/kemai/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # buildInputs
-  libXScrnSaver,
+  libxscrnsaver,
   magic-enum,
 
   # nativeBuildInputs
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    libXScrnSaver
+    libxscrnsaver
     magic-enum
     qtbase
     qtconnectivity
diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
index 6dae827bc2da..8a7a3313aa0e 100644
--- a/pkgs/applications/misc/rescuetime/default.nix
+++ b/pkgs/applications/misc/rescuetime/default.nix
@@ -9,7 +9,7 @@
   libxext,
   libx11,
   mkDerivation,
-  libXScrnSaver,
+  libxscrnsaver,
   writeScript,
   common-updater-scripts,
   curl,
@@ -53,7 +53,7 @@ mkDerivation rec {
           libXtst
           libxext
           libx11
-          libXScrnSaver
+          libxscrnsaver
         ]
       }" \
       $out/bin/rescuetime
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index ca98f57f1db7..44ddebd104f1 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -59,7 +59,7 @@
   glib,
   gtk3,
   dbus-glib,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcursor,
   libXtst,
   libxshmfence,
@@ -357,7 +357,7 @@ let
       glib
       gtk3
       dbus-glib
-      libXScrnSaver
+      libxscrnsaver
       libxcursor
       libXtst
       libxshmfence
@@ -417,7 +417,7 @@ let
       glib
       gtk3
       dbus-glib
-      libXScrnSaver
+      libxscrnsaver
       libxcursor
       libXtst
       libxshmfence
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index b901f31972c6..449b19e005ab 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -13,6 +13,7 @@
   ## various stuff that can be plugged in
   ffmpeg_7,
   xorg,
+  libxscrnsaver,
   libxext,
   libx11,
   alsa-lib,
@@ -101,7 +102,7 @@ let
             libva
             libgbm
             libnotify
-            xorg.libXScrnSaver
+            libxscrnsaver
             cups
             pciutils
             vulkan-loader
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 5be72222c3d0..d1cab0309a90 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -33,7 +33,7 @@
   libuuid,
   libva,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     libxdamage
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     libxcb
     libxshmfence
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcb
       pango
       pipewire
-      libXScrnSaver
+      libxscrnsaver
       libappindicator-gtk3
       libdbusmenu
       wayland
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 5452fdddf8cc..bce796b8aa10 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -87,7 +88,7 @@ stdenv.mkDerivation (
       libxrender
       libx11
       xorg.libXtst
-      xorg.libXScrnSaver
+      libxscrnsaver
       libgbm
       gtk3
       atk
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index d55c5b6e703f..cff21dd33d16 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -18,7 +18,7 @@
   lib,
   libice,
   libsm,
-  libXScrnSaver,
+  libxscrnsaver,
   libxext,
   libgcrypt,
   libgnt,
@@ -76,7 +76,7 @@ let
         gst_all_1.gstreamer
         libice
         libsm
-        libXScrnSaver
+        libxscrnsaver
         libxext
         libgnt
         libidn
diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index d5a3de1ae533..03be31854dbc 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -20,7 +20,7 @@
   readline,
   sqlite,
   autoAwaySupport ? true,
-  libXScrnSaver,
+  libxscrnsaver,
   libx11,
   notifySupport ? true,
   libnotify,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ]
   ++ lib.optionals autoAwaySupport [
-    libXScrnSaver
+    libxscrnsaver
     libx11
   ]
   ++ lib.optionals notifySupport [
diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 86d1f2f7f260..5f1f135b2f5a 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -10,7 +10,7 @@
   qttools,
   libidn,
   qca-qt5,
-  libXScrnSaver,
+  libxscrnsaver,
   hunspell,
   libsecret,
   libgcrypt,
@@ -75,7 +75,7 @@ mkDerivation rec {
     qtx11extras
     libidn
     qca-qt5
-    libXScrnSaver
+    libxscrnsaver
     hunspell
     libsecret
     libgcrypt
diff --git a/pkgs/applications/networking/instant-messengers/psi/default.nix b/pkgs/applications/networking/instant-messengers/psi/default.nix
index 9b7ac59cd4e1..4d536cc9c5fc 100644
--- a/pkgs/applications/networking/instant-messengers/psi/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi/default.nix
@@ -10,7 +10,7 @@
   qtwebengine,
   libidn,
   qca-qt5,
-  libXScrnSaver,
+  libxscrnsaver,
   hunspell,
 }:
 
@@ -38,7 +38,7 @@ mkDerivation rec {
     qtwebengine
     libidn
     qca-qt5
-    libXScrnSaver
+    libxscrnsaver
     hunspell
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
index 95a276848d96..a56d892cf2c2 100644
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
@@ -14,6 +14,7 @@
   imagemagick,
   twemoji-color-font,
   xorg,
+  libxscrnsaver,
   libxcursor,
   libx11,
   libsodium,
@@ -55,7 +56,7 @@ mkDerivation rec {
     qtwebsockets
     qtimageformats
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcursor
     xorg.xkeyboardconfig
   ];
diff --git a/pkgs/applications/networking/instant-messengers/vacuum/default.nix b/pkgs/applications/networking/instant-messengers/vacuum/default.nix
index 24ad186a1120..402a40df3100 100644
--- a/pkgs/applications/networking/instant-messengers/vacuum/default.nix
+++ b/pkgs/applications/networking/instant-messengers/vacuum/default.nix
@@ -12,7 +12,7 @@
   openssl,
   xorgproto,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   xz,
   zlib,
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     openssl
     xorgproto
     libx11
-    libXScrnSaver
+    libxscrnsaver
     xz
     zlib
   ];
diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
index 48e29311b7a9..2a7012bc32a5 100644
--- a/pkgs/applications/networking/p2p/retroshare/default.nix
+++ b/pkgs/applications/networking/p2p/retroshare/default.nix
@@ -14,7 +14,7 @@
   libxslt,
   sqlcipher,
   rapidjson,
-  libXScrnSaver,
+  libxscrnsaver,
   qtbase,
   qtx11extras,
   qtmultimedia,
@@ -60,7 +60,7 @@ mkDerivation rec {
     qtbase
     libgnome-keyring
     bzip2
-    libXScrnSaver
+    libxscrnsaver
     libxml2
     libxslt
     sqlcipher
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 26d3c41c4870..714b7f7290e0 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxmu,
   libxinerama,
@@ -209,7 +210,7 @@ stdenv.mkDerivation rec {
     stdenv.cc.cc
     (lib.getLib systemd)
     woff2
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxaw
     libxmu
     xorg.libXtst
@@ -224,7 +225,7 @@ stdenv.mkDerivation rec {
     pcsclite
 
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxext
     libxfixes
     libxinerama
diff --git a/pkgs/applications/video/kaffeine/default.nix b/pkgs/applications/video/kaffeine/default.nix
index 77613e06d1bc..c730a82499a6 100644
--- a/pkgs/applications/video/kaffeine/default.nix
+++ b/pkgs/applications/video/kaffeine/default.nix
@@ -9,7 +9,7 @@
   libx11,
   kidletime,
   kdelibs4support,
-  libXScrnSaver,
+  libxscrnsaver,
   wrapQtAppsHook,
   qtx11extras,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     kidletime
     qtx11extras
     kdelibs4support
-    libXScrnSaver
+    libxscrnsaver
   ];
 
   meta = {
diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index a5f9b7301ee6..405fce23f66d 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -27,7 +27,7 @@
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
   screenSaverSupport ? true,
-  libXScrnSaver,
+  libxscrnsaver,
   vdpauSupport ? false,
   libvdpau,
   cddaSupport ? !stdenv.hostPlatform.isDarwin,
@@ -167,7 +167,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional x264Support x264
   ++ lib.optional pulseSupport libpulseaudio
-  ++ lib.optional screenSaverSupport libXScrnSaver
+  ++ lib.optional screenSaverSupport libxscrnsaver
   ++ lib.optional lameSupport lame
   ++ lib.optional vdpauSupport libvdpau
   ++ lib.optional speexSupport speex
diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
index 2eae324b17e3..959330cc72f4 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
@@ -17,7 +17,7 @@
   qtbase,
   stdenv,
   websocketpp,
-  libXScrnSaver,
+  libxscrnsaver,
   libusb1,
   pkg-config,
 # #FIXME: Could not get cmake to pick up on these dependencies
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     procps
     qtbase
     websocketpp
-    libXScrnSaver
+    libxscrnsaver
     libusb1
   ];
 
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 4e31db14515c..4536d3f6b356 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -92,7 +93,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXtst
     makeWrapper
     wrapGAppsHook3
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 98a161403fea..724b17279e59 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -163,7 +163,7 @@ rec {
         libxdamage
         libxcursor
         libxrender
-        xorg.libXScrnSaver
+        libxscrnsaver
         xorg.libXxf86vm
         libxi
         libsm
diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
index 6d757248d69b..39d5b9776a45 100644
--- a/pkgs/by-name/an/anarch/package.nix
+++ b/pkgs/by-name/an/anarch/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   SDL2,
-  xorg,
+  libxscrnsaver,
   libxrandr,
   libxi,
   libxfixes,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxext
     libxi
-    xorg.libXScrnSaver
+    libxscrnsaver
   ];
 
   # upstream is an error-prone make/build script
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 9e4f44718e22..9eb49286d147 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -20,7 +20,7 @@
   libxfixes,
   libxcursor,
   libxi,
-  libXScrnSaver,
+  libxscrnsaver,
   makeDesktopItem,
 }:
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxcursor
     libxi
-    libXScrnSaver
+    libxscrnsaver
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 1aaaf3b6142a..ae4b53f707ea 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -81,7 +82,7 @@ let
     stdenv.cc.cc
     systemd
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 1fa0122750f6..4add936cce37 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -12,7 +12,7 @@
   libtiff,
   libjpeg,
   libpng,
-  libXScrnSaver,
+  libxscrnsaver,
   writeText,
   libxdmcp,
   libxau,
@@ -142,7 +142,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxext
     libxrender
-    libXScrnSaver
+    libxscrnsaver
     libxdmcp
     libxau
     openssl
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index ab3981675a33..f7072307e09d 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -84,7 +85,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxrender
     xorg.libXtst
-    xorg.libXScrnSaver
+    libxscrnsaver
     libuuid
     libdrm
     libgbm
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index c304b9c7f38b..f889f2e16fdb 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -18,7 +18,7 @@
   libxinerama,
   libxext,
   libxcursor,
-  libXScrnSaver,
+  libxscrnsaver,
   libGL,
   libxcb,
   vst2-sdk,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxext
     libxcursor
-    libXScrnSaver
+    libxscrnsaver
     curl
     gtk3
     webkitgtk_4_1
@@ -152,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxinerama
       libxext
       libxcursor
-      libXScrnSaver
+      libxscrnsaver
     ]
   }";
 
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index bbf490ad0254..b33d40f4cc64 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
     udev
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
index 9171a9d7c16f..8068f75f7764 100644
--- a/pkgs/by-name/bo/boinc/package.nix
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -19,7 +19,7 @@
   sqlite,
   gtk3,
   patchelf,
-  libXScrnSaver,
+  libxscrnsaver,
   libnotify,
   libx11,
   libxcb,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libjpeg
     wxGTK32
     gtk3
-    libXScrnSaver
+    libxscrnsaver
     libnotify
     libx11
     libxcb
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 265a5d4e9860..747ba5573a11 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -22,7 +22,7 @@
   gtk4,
   qt6,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -113,7 +113,7 @@ let
     libx11
     libGL
     libxkbcommon
-    libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index a56b307e71c8..2aae204e6576 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -16,7 +16,7 @@
   libjpeg,
   libxmu,
   libxdmcp,
-  libXScrnSaver,
+  libxscrnsaver,
   bdftopcf,
   ncompress,
   mkfontscale,
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libxmu
     libxdmcp
-    libXScrnSaver
+    libxscrnsaver
     tcl
     libxaw
     ksh
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 0936f87c8219..1463f20b1224 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -142,7 +142,7 @@ buildFHSEnv {
       libxinerama
       libxi
       libxrandr
-      xorg.libXScrnSaver
+      libxscrnsaver
       xorg.libXxf86vm
       libxau
       libxdmcp
diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 5dee5300221f..1a571c3d3e94 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -19,7 +19,7 @@
   libxslt,
   nspr,
   nss,
-  xorg,
+  libxscrnsaver,
   libx11,
   libsm,
   libice,
@@ -71,7 +71,7 @@ let
       libice
       libsm
       libx11
-      xorg.libXScrnSaver
+      libxscrnsaver
     ];
 
     unpackPhase = ''
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 4fc73208d045..c1a8af071f4d 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -92,7 +93,7 @@ let
       libice
       libsm
       libx11
-      xorg.libXScrnSaver
+      libxscrnsaver
       libxcomposite
       libxcursor
       libxdamage
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 01a0accefebb..aa053b1c23dc 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -14,7 +14,7 @@
   libxinerama,
   libxkbcommon,
   libxrandr,
-  libXScrnSaver,
+  libxscrnsaver,
   libXxf86vm,
   udev,
   vulkan-loader, # (not used by default, enable in settings menu)
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxkbcommon
     libxrandr
-    libXScrnSaver
+    libxscrnsaver
     libXxf86vm
     udev
     vulkan-loader
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 02b8b2dd8631..34300c052402 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -6,7 +6,7 @@
   fetchzip,
   lib,
   libGL,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcursor,
   libxi,
   libxinerama,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libGL
-    libXScrnSaver
+    libxscrnsaver
     libxcursor
     libxi
     libxinerama
diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index 2fb2922e9bc7..9b32ebb6ffda 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -15,7 +15,7 @@
   gdk-pixbuf,
   glib,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   wayland,
   wayland-protocols,
   libxinerama,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withX11 [
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxinerama
     xorgproto
     libxrandr
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index 04da8da3f174..f48d9eda5064 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -26,7 +26,7 @@
   libxinerama,
   libxmp,
   libxrandr,
-  libXScrnSaver,
+  libxscrnsaver,
   libXxf86vm,
   mpg123,
   nlohmann_json,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    libXScrnSaver
+    libxscrnsaver
     libXxf86vm
     libdecor
   ];
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 5f93984d8de0..4d6c64304632 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -150,7 +150,7 @@ buildFHSEnv {
       xorg.libXtst
 
       # for running Electron before 10.0.0 inside
-      xorg.libXScrnSaver
+      libxscrnsaver
 
       # for running Electron before 8.0.0 inside
       libuuid
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index a5d01e618639..7b23540f867b 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   dpkg,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxi,
   libx11,
@@ -61,7 +62,7 @@ let
     libsm
     libice
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcb
     libcap
     glib
diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index 047e65dbeadc..39b24e465d3b 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   libnotify,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxext,
   libXtst,
   libuuid,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libnotify
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxext
     libXtst
     libuuid
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index 3b80058a417c..5246b5be36f6 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
 
     # ue4
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxau
     libxcursor
     libxext
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index c8b835eb1cc2..25e4e4458dfd 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -87,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
         xorg_sys_opengl
         util-linux
         libxrandr
-        xorg.libXScrnSaver
+        libxscrnsaver
         alsa-lib
         dbus.lib
         at-spi2-atk
diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index 63d8fbeb2ef9..34268dcfbc02 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -11,7 +11,7 @@
   autoPatchelfHook,
   makeWrapper,
   electron,
-  libXScrnSaver,
+  libxscrnsaver,
   libXtst,
   libappindicator,
   libgcc,
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   libPath = lib.makeLibraryPath [
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     libappindicator
   ];
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index c6424dc79775..1bec87947768 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -21,7 +21,7 @@
   lib,
   libGL,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -96,7 +96,7 @@ let
     gnutls
     libGL
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index 4cbefda35698..57f7b0a7fc5c 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -24,7 +24,7 @@
   pkg-config,
   stdenv,
   udev,
-  xorg,
+  libxscrnsaver,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage rec {
         pciutils
         pipewire
         udev
-        xorg.libXScrnSaver
+        libxscrnsaver
       ]
       ++ gtk_modules
       ++ extraLibs;
diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index f6b921815ce2..fc370f63110a 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -7,7 +7,7 @@
   libxkbcommon,
   openssl,
   pkg-config,
-  xorg,
+  libxscrnsaver,
   libxi,
   libxcursor,
   libx11,
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     libxkbcommon
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcursor
     libxi
     vulkan-loader
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index c07629f72762..0b9de2ad9faf 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -27,7 +27,7 @@
   krb5,
   libGL,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -116,7 +116,7 @@ let
       libxi
       libxcb
       glib
-      libXScrnSaver
+      libxscrnsaver
       libxkbfile
       libXtst
       nss
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 214bacf9c502..86ef05175e34 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -36,7 +36,7 @@
   libxkbcommon,
   libxrandr,
   libxrender,
-  libXScrnSaver,
+  libxscrnsaver,
   libxshmfence,
   libXtst,
   libgbm,
@@ -141,7 +141,7 @@ let
     libxkbcommon
     libxrandr
     libxrender
-    libXScrnSaver
+    libxscrnsaver
     libxshmfence
     libXtst
     libgbm
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index f55652a238c4..23ebf32074e9 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -9,7 +9,7 @@
   freetype,
   fontconfig,
   libxrender,
-  libXScrnSaver,
+  libxscrnsaver,
   libxext,
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
         freetype
         fontconfig
         libxrender
-        libXScrnSaver
+        libxscrnsaver
         libxext
       ];
     in
diff --git a/pkgs/by-name/ha/hakuneko/package.nix b/pkgs/by-name/ha/hakuneko/package.nix
index 14af708e1c83..41ff2d0a2d9a 100644
--- a/pkgs/by-name/ha/hakuneko/package.nix
+++ b/pkgs/by-name/ha/hakuneko/package.nix
@@ -13,6 +13,7 @@
   nspr,
   systemd,
   xorg,
+  libxscrnsaver,
 }:
 let
   desktopItem = makeDesktopItem {
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     nss
     nspr
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXtst
     systemd
   ];
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index a0763fa042ae..1833b8db7354 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -57,7 +57,7 @@ buildFHSEnv {
       libxdamage
       xorg.libXtst
       libxcb
-      xorg.libXScrnSaver
+      libxscrnsaver
       libxrandr
       libxcb
       libxkbfile
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 9ff9915d00b2..2656027e9d7e 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -17,7 +17,7 @@
   libxcursor,
   cairo,
   libxfixes,
-  libXScrnSaver,
+  libxscrnsaver,
   libnotify,
   glib,
   gtk3,
@@ -51,7 +51,7 @@ let
     libappindicator-gtk3
     curl
     libxfixes
-    libXScrnSaver
+    libxscrnsaver
     libxcursor
     cairo
   ];
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index cbb521d08860..548c51348dcd 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -22,7 +22,7 @@
   libxrender,
   libx11,
   libXtst,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcb,
   nss,
   nspr,
@@ -63,7 +63,7 @@ let
     libxrender
     libx11
     libXtst
-    libXScrnSaver
+    libxscrnsaver
     nss
     nspr
     alsa-lib
diff --git a/pkgs/by-name/ji/jitsi/package.nix b/pkgs/by-name/ji/jitsi/package.nix
index cc1c63f77f00..6317b75a7e2c 100644
--- a/pkgs/by-name/ji/jitsi/package.nix
+++ b/pkgs/by-name/ji/jitsi/package.nix
@@ -13,6 +13,7 @@
   libpulseaudio,
   openssl,
   xorg,
+  libxscrnsaver,
   libxext,
   libx11,
 }:
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
     openssl
     libx11
     libxext
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXv
   ];
 
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index 62f9be07848d..9f2ecc97c5cb 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -23,7 +23,7 @@
   libxcomposite,
   libxext,
   libxrandr,
-  libXScrnSaver,
+  libxscrnsaver,
   libXtst,
   libxshmfence,
 }:
@@ -59,7 +59,7 @@ let
     libxcomposite
     libxext
     libxrandr
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     libxshmfence
     gnome-keyring
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index e76c90cdba4b..4c1b58e89594 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -27,7 +27,7 @@
   vulkan-loader,
   libasyncns,
   pango,
-  xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -88,7 +88,7 @@ let
     libxinerama
     libxi
     libxrandr
-    xorg.libXScrnSaver
+    libxscrnsaver
   ];
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/li/lightlocker/package.nix b/pkgs/by-name/li/lightlocker/package.nix
index a0a0d9412a18..0d960bddb718 100644
--- a/pkgs/by-name/li/lightlocker/package.nix
+++ b/pkgs/by-name/li/lightlocker/package.nix
@@ -11,7 +11,7 @@
   intltool,
   dbus-glib,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libXxf86vm,
   libxext,
   systemd,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxext
     libXxf86vm
     systemd
diff --git a/pkgs/by-name/li/lightum/package.nix b/pkgs/by-name/li/lightum/package.nix
index 3dfa1bc312eb..3bcd461a098b 100644
--- a/pkgs/by-name/li/lightum/package.nix
+++ b/pkgs/by-name/li/lightum/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxext,
   glib,
   dbus,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     dbus
     glib
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxext
     systemd
   ];
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 5861f247d38f..4860b936c30f 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -19,7 +19,7 @@
   libxext,
   libxrandr,
   libxi,
-  libXScrnSaver,
+  libxscrnsaver,
   libxinerama,
   libxcursor,
   libxpresent,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals xorgSupport [
     libxkbcommon
     libxi
-    libXScrnSaver
+    libxscrnsaver
     libxinerama
     libxcursor
     libxpresent
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 5df7fcf50108..de962dc9dfc6 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -44,7 +44,7 @@ let
       libxcomposite
       libxfixes
       xorg.libXtst
-      xorg.libXScrnSaver
+      libxscrnsaver
       libice
       xorg.libXt
     ];
diff --git a/pkgs/by-name/ma/mailspring/linux.nix b/pkgs/by-name/ma/mailspring/linux.nix
index 96b25cec1b21..342c9a67f923 100644
--- a/pkgs/by-name/ma/mailspring/linux.nix
+++ b/pkgs/by-name/ma/mailspring/linux.nix
@@ -19,6 +19,7 @@
   openssl,
   udev,
   xorg,
+  libxscrnsaver,
   libxdamage,
   libxshmfence,
   libxkbfile,
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     nss
     libxkbfile
     libxdamage
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXtst
     libxshmfence
     libgbm
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 5a6c9252d644..f39169379f0f 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxmu,
@@ -132,7 +133,7 @@ stdenv.mkDerivation {
     libice
     libsm
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index fbf8c70b2e8b..22f5d283ebef 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -36,7 +36,7 @@
   libxkbcommon,
   libxrandr,
   libxrender,
-  libXScrnSaver,
+  libxscrnsaver,
   libxshmfence,
   libXtst,
   libgbm,
@@ -133,7 +133,7 @@ let
     libxkbcommon
     libxrandr
     libxrender
-    libXScrnSaver
+    libxscrnsaver
     libxshmfence
     libXtst
     libgbm
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index ef989f69b934..2f7e3ab1ed50 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -102,7 +103,7 @@ let
     stdenv.cc.cc
     systemd
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 08352926cfa4..2b4d638c1059 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -14,7 +14,7 @@
   lcms2,
   libGL,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxext,
   libxpresent,
   libxrandr,
@@ -222,7 +222,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxrandr
     libxpresent
-    libXScrnSaver
+    libxscrnsaver
   ]
   ++ lib.optionals zimgSupport [ zimg ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ nv-codec-headers-11 ];
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 0995f0cf01b4..ba766465bee3 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -61,7 +62,7 @@ let
     libnotify
     libgbm
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index f3c5132f1e74..918dfc3f4dd8 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -95,7 +96,7 @@ let
     libxi
     libxrandr
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxshmfence
     xorg.libXtst
     zlib
diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
index d4c23eb284d1..faff76b1a9a7 100644
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ b/pkgs/by-name/nz/nzportable/fteqw.nix
@@ -15,6 +15,7 @@
   gnutls,
   libGL,
   xorg,
+  libxscrnsaver,
   libxrandr,
   libxi,
   libxcursor,
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxrandr
     libxcursor
-    xorg.libXScrnSaver
+    libxscrnsaver
     dbus
     fontconfig
     libjpeg
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index e4fdb7c3d862..2bba9e4ff63e 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -111,7 +111,7 @@ let
           libxkbfile
           libxrandr
           libxrender
-          xorg.libXScrnSaver
+          libxscrnsaver
           xorg.libXtst
           zlib
           libxml2_13
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 0daf6a14a5ce..f7675d4c14b2 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -126,7 +127,7 @@ let
       libxi
       libxrandr
       libxrender
-      xorg.libXScrnSaver
+      libxscrnsaver
       xorg.libXtst
     ];
 
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 3eec56825158..11d094fc6d88 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -59,7 +60,7 @@ let
     pango
     libx11
     libxcb
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index d1ca910593f9..e6e8147cab87 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -25,7 +25,7 @@
   libxfixes,
   libxrender,
   libXtst,
-  libXScrnSaver,
+  libxscrnsaver,
   nss,
   nspr,
   alsa-lib,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxrender
     libXtst
-    libXScrnSaver
+    libxscrnsaver
     nss
     nspr
     alsa-lib
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 29e2ee18d9b9..d9c7a3cf3e37 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -19,7 +19,7 @@
   gsettings-desktop-schemas,
   gtk3,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     gtk3
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 2097d80aca69..54d1c0d17760 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -26,7 +26,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXScrnSaver,
+  libxscrnsaver,
   libXtst,
   libdrm,
   libgbm,
@@ -134,7 +134,7 @@ stdenv.mkDerivation {
           libxi
           libxrandr
           libxrender
-          libXScrnSaver
+          libxscrnsaver
           libxkbcommon
           libXtst
           nspr
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index b99a16486921..84f22ae9aa68 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -25,7 +25,7 @@
   libpulseaudio,
   libuuid,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libuuid
     libxdamage
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     libxcb
     libxshmfence
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
     libxcb
     pango
     systemd
-    libXScrnSaver
+    libxscrnsaver
     libappindicator-gtk3
     libdbusmenu
   ];
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index 86bbbe58aded..dbf8c6b60167 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -89,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrandr
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/qt/qtox/package.nix b/pkgs/by-name/qt/qtox/package.nix
index e78d0c027d30..63cdc98ce4a0 100644
--- a/pkgs/by-name/qt/qtox/package.nix
+++ b/pkgs/by-name/qt/qtox/package.nix
@@ -9,7 +9,7 @@
   libtoxcore,
   libpthread-stubs,
   libxdmcp,
-  libXScrnSaver,
+  libxscrnsaver,
   ffmpeg,
   filter-audio,
   libexif,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libtoxcore
     libpthread-stubs
     libxdmcp
-    libXScrnSaver
+    libxscrnsaver
     ffmpeg
     filter-audio
     libexif
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 917d8c9c0237..62ddcff6e353 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -54,7 +54,7 @@ buildFHSEnv rec {
       libsm
       libxau
       libxdmcp
-      xorg.libXScrnSaver
+      libxscrnsaver
       libudev0-shim
       bzip2
       brotli
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index 5f10e8e10934..a195a9773421 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -73,7 +74,7 @@ let
     libxcomposite
     libxfixes
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
   ];
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index d1878e1e7e24..23c856d8d2f2 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -13,7 +13,7 @@
   glib,
   gtk3,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -64,7 +64,7 @@ let
     nss
     pango
     stdenv.cc.cc
-    libXScrnSaver
+    libxscrnsaver
     libxcursor
     libxrender
     libXtst
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index b7c3d8ffd62f..245fac231030 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -61,7 +61,7 @@ appimageTools.wrapType2 {
       cairo
       expat
       libxrandr
-      xorg.libXScrnSaver
+      libxscrnsaver
       alsa-lib
       at-spi2-core
       cups
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 4f6be2a4e366..834520a24a0a 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -19,7 +19,7 @@
   libgbm,
   libx11,
   libxcb,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcursor,
   libxext,
   libxfixes,
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals x11Support [
       libx11
       libxcb
-      libXScrnSaver
+      libxscrnsaver
       libxcursor
       libxext
       libxfixes
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 927da68bd169..f519be489f31 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -34,7 +34,7 @@
   libxfixes,
   libxrender,
   libXtst,
-  libXScrnSaver,
+  libxscrnsaver,
   nss,
   nspr,
   alsa-lib,
@@ -169,7 +169,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index d274b0d1cdc5..c9dd0e775139 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -95,7 +96,7 @@ stdenv.mkDerivation rec {
       systemd
       wayland
       libx11
-      xorg.libXScrnSaver
+      libxscrnsaver
       libxcomposite
       libxcursor
       libxdamage
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index f11e88fb6d35..a5b1d1bcc58a 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -20,7 +20,7 @@
   libdrm,
   libgbm,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxcursor,
   libxdamage,
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     libdrm
     libxdamage
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     libxcb
     libxshmfence
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
     nss
     libxcb
     pango
-    libXScrnSaver
+    libxscrnsaver
     udev
   ];
 
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 77fa01c31c9b..c1123ace9a69 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -104,7 +105,7 @@ let
     libxi
     libxrandr
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxshmfence
     xorg.libXtst
     zlib
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 34802ef4d19c..215a2aeb5e09 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -27,6 +27,7 @@
   udev,
   libGL,
   xorg,
+  libxscrnsaver,
   libxfixes,
   libxdamage,
   libx11,
@@ -64,7 +65,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nss
     pipewire
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxdamage
     libxfixes
     libxshmfence
diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index 02b844062b45..477bb59f8167 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -10,6 +10,7 @@
   libvpx,
   libxslt,
   xorg,
+  libxscrnsaver,
   libxdamage,
   minizip,
   nss,
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
     libevent
     libvpx
     libxslt
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxdamage
     xorg.libXtst
     minizip
diff --git a/pkgs/by-name/tr/trillian-im/package.nix b/pkgs/by-name/tr/trillian-im/package.nix
index cdb45ac0fd0d..c86079475646 100644
--- a/pkgs/by-name/tr/trillian-im/package.nix
+++ b/pkgs/by-name/tr/trillian-im/package.nix
@@ -12,7 +12,7 @@
   libnotify,
   libsecret,
   pangomm,
-  xorg,
+  libxscrnsaver,
   libpulseaudio,
   librsvg,
   libzip,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libnotify
     libsecret
     pangomm
-    xorg.libXScrnSaver
+    libxscrnsaver
     libpulseaudio
     librsvg
     libzip
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index f05492bed5ff..c073535e82f9 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
         libxfixes
         libxcb
         libxshmfence
-        xorg.libXScrnSaver
+        libxscrnsaver
         xorg.libXtst
 
         # Unity Hub additional dependencies
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 7a4140f47754..83e61959e757 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -33,7 +33,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXScrnSaver,
+  libxscrnsaver,
   libXtst,
   libgbm,
   nspr,
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     libgbm
     nspr
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index ce74a95df14f..8858b5edbb75 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -156,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrandr
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXtst
     libxcb
     xorg.xcbutilimage
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index e775ac018141..0772c1d5951c 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -14,7 +14,7 @@
   libXt,
   libxi,
   libxcursor,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcomposite,
   libxdamage,
   libXtst,
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
     libxft
     libxcursor
     libxfixes
-    libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxdamage
     libXtst
diff --git a/pkgs/by-name/vk/vk-messenger/package.nix b/pkgs/by-name/vk/vk-messenger/package.nix
index bcb4c86de7aa..0f68799e0ee7 100644
--- a/pkgs/by-name/vk/vk-messenger/package.nix
+++ b/pkgs/by-name/vk/vk-messenger/package.nix
@@ -6,6 +6,7 @@
   undmg,
   autoPatchelfHook,
   xorg,
+  libxscrnsaver,
   libxdamage,
   libxkbfile,
   gtk3,
@@ -66,7 +67,7 @@ let
     buildInputs = [
       libxdamage
       xorg.libXtst
-      xorg.libXScrnSaver
+      libxscrnsaver
       libxkbfile
       gtk3
       nss
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 2b04e3e2b3c4..7891498480f8 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -132,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrandr
     libxrender
-    xorg.libXScrnSaver
+    libxscrnsaver
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 14d6cdcf6fbf..b61ca1138f4b 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -52,7 +52,7 @@
   p7zip,
   onetbb,
   wayland,
-  libXScrnSaver,
+  libxscrnsaver,
 }:
 
 stdenv.mkDerivation rec {
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     libxshmfence
     xcbutil
     xcbutilimage
-    libXScrnSaver
+    libxscrnsaver
     xcbutilkeysyms
     xcbutilrenderutil
     xcbutilwm
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index e0f7881e053a..53637c912200 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -98,7 +99,7 @@ let
     libxft
     libxcursor
     libxfixes
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxdamage
     xorg.libXtst
diff --git a/pkgs/by-name/wi/wired/package.nix b/pkgs/by-name/wi/wired/package.nix
index f8707c9208cf..37fd5e7a5b44 100644
--- a/pkgs/by-name/wi/wired/package.nix
+++ b/pkgs/by-name/wi/wired/package.nix
@@ -6,7 +6,7 @@
   dbus,
   pango,
   cairo,
-  xorg,
+  libxscrnsaver,
   libxrandr,
   libxi,
   libxcursor,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     dbus
     pango
     cairo
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcursor
     libxrandr
     libx11
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 545b4f511f19..394c59c5b9ce 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -12,7 +12,7 @@
   pkg-config,
   libice,
   libsm,
-  libXScrnSaver,
+  libxscrnsaver,
   libXtst,
   gobject-introspection,
   glib,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libice
     libsm
-    libXScrnSaver
+    libxscrnsaver
     libXtst
     glib
     glibmm
diff --git a/pkgs/by-name/xa/xautolock/package.nix b/pkgs/by-name/xa/xautolock/package.nix
index 77bdcf2f43f6..e2692cadf667 100644
--- a/pkgs/by-name/xa/xautolock/package.nix
+++ b/pkgs/by-name/xa/xautolock/package.nix
@@ -6,7 +6,7 @@
   gccmakedep,
   libx11,
   libxext,
-  libXScrnSaver,
+  libxscrnsaver,
   xorgproto,
   nixosTests,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXScrnSaver
+    libxscrnsaver
     xorgproto
   ];
 
diff --git a/pkgs/by-name/xf/xfce4-screensaver/package.nix b/pkgs/by-name/xf/xfce4-screensaver/package.nix
index 24bbae58e2ae..a4cefb0fc5c2 100644
--- a/pkgs/by-name/xf/xfce4-screensaver/package.nix
+++ b/pkgs/by-name/xf/xfce4-screensaver/package.nix
@@ -15,7 +15,7 @@
   glib,
   gtk3,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxrandr,
   libwnck,
   libxfce4ui,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxrandr
     libwnck
     libxfce4ui
diff --git a/pkgs/by-name/xi/xidlehook/package.nix b/pkgs/by-name/xi/xidlehook/package.nix
index 682014158cdd..7c4134448272 100644
--- a/pkgs/by-name/xi/xidlehook/package.nix
+++ b/pkgs/by-name/xi/xidlehook/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitLab,
   python3,
-  xorg,
+  libxscrnsaver,
   libx11,
   libxcb,
   libpulseaudio,
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     libx11
     libxcb
-    xorg.libXScrnSaver
+    libxscrnsaver
     libpulseaudio
   ];
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xp/xprintidle-ng/package.nix b/pkgs/by-name/xp/xprintidle-ng/package.nix
index 192fee8f3ed5..188bf4549515 100644
--- a/pkgs/by-name/xp/xprintidle-ng/package.nix
+++ b/pkgs/by-name/xp/xprintidle-ng/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
   libxext,
   gnulib,
   autoconf,
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXScrnSaver
+    libxscrnsaver
     libxext
   ];
 
diff --git a/pkgs/by-name/xp/xprintidle/package.nix b/pkgs/by-name/xp/xprintidle/package.nix
index dba9199c3a48..8928cf4db061 100644
--- a/pkgs/by-name/xp/xprintidle/package.nix
+++ b/pkgs/by-name/xp/xprintidle/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   pkg-config,
-  xorg,
+  libxscrnsaver,
   libxext,
   libx11,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    xorg.libXScrnSaver
+    libxscrnsaver
     libx11
     libxext
   ];
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 5f539aadaafb..65c042b39c11 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -10,7 +10,7 @@
   libxmu,
   libxrandr,
   libxext,
-  libXScrnSaver,
+  libxscrnsaver,
   pam,
   apacheHttpd,
   pamtester,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libxmu
     libxrandr
     libxext
-    libXScrnSaver
+    libxscrnsaver
     pam
     apacheHttpd
     pamtester
diff --git a/pkgs/by-name/xs/xssproxy/package.nix b/pkgs/by-name/xs/xssproxy/package.nix
index 159f61b49136..fbe4d210cd77 100644
--- a/pkgs/by-name/xs/xssproxy/package.nix
+++ b/pkgs/by-name/xs/xssproxy/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   glib,
   pkg-config,
-  xorg,
+  libxscrnsaver,
   libx11,
   dbus,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     dbus
   ];
 
diff --git a/pkgs/by-name/xs/xssstate/package.nix b/pkgs/by-name/xs/xssstate/package.nix
index 91e6a52aec00..8572a6ecccf0 100644
--- a/pkgs/by-name/xs/xssstate/package.nix
+++ b/pkgs/by-name/xs/xssstate/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchgit,
   libx11,
-  libXScrnSaver,
+  libxscrnsaver,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xssstate";
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXScrnSaver
+    libxscrnsaver
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xu/xunlei-uos/package.nix b/pkgs/by-name/xu/xunlei-uos/package.nix
index bc1e494635d3..a25ba1626a25 100644
--- a/pkgs/by-name/xu/xunlei-uos/package.nix
+++ b/pkgs/by-name/xu/xunlei-uos/package.nix
@@ -13,7 +13,7 @@
   dbus-glib,
   libXtst,
   libxdamage,
-  libXScrnSaver,
+  libxscrnsaver,
 }:
 
 let
@@ -48,7 +48,7 @@ let
       dbus-glib
       libXtst
       libxdamage
-      libXScrnSaver
+      libxscrnsaver
     ];
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index c739747b2cb4..5439a1424c0e 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -15,7 +15,7 @@
   libxinerama,
   libxkbcommon,
   libxrandr,
-  libXScrnSaver,
+  libxscrnsaver,
   libXxf86vm,
   udev,
   vulkan-loader,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxkbcommon
     libxrandr
-    libXScrnSaver
+    libxscrnsaver
     libXxf86vm
     udev
     vulkan-loader
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 08588cae7c12..5e6f6ad7ce21 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -145,7 +146,7 @@ stdenv.mkDerivation rec {
     poppler
     util-linux
     wayland
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxdamage
     libxext
diff --git a/pkgs/desktops/lxqt/liblxqt/default.nix b/pkgs/desktops/lxqt/liblxqt/default.nix
index 830f8e5bc01e..662769fc4801 100644
--- a/pkgs/desktops/lxqt/liblxqt/default.nix
+++ b/pkgs/desktops/lxqt/liblxqt/default.nix
@@ -5,7 +5,7 @@
   cmake,
   gitUpdater,
   kwindowsystem,
-  libXScrnSaver,
+  libxscrnsaver,
   libqtxdg,
   lxqt-build-tools,
   polkit-qt-1,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     kwindowsystem
-    libXScrnSaver
+    libxscrnsaver
     libqtxdg
     polkit-qt-1
     qtsvg
diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index 8a67b7a2744e..3cdd6e125bf1 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -5,7 +5,7 @@
   cmake,
   glib,
   kwindowsystem,
-  libXScrnSaver,
+  libxscrnsaver,
   libxcursor,
   libxdmcp,
   libkscreen,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib.bin
     kwindowsystem
-    libXScrnSaver
+    libxscrnsaver
     libxcursor
     libxdmcp
     libkscreen
diff --git a/pkgs/desktops/mate/mate-screensaver/default.nix b/pkgs/desktops/mate/mate-screensaver/default.nix
index 450bdef5132c..31e8cc3eb96d 100644
--- a/pkgs/desktops/mate/mate-screensaver/default.nix
+++ b/pkgs/desktops/mate/mate-screensaver/default.nix
@@ -6,7 +6,7 @@
   gettext,
   gtk3,
   dbus-glib,
-  libXScrnSaver,
+  libxscrnsaver,
   libnotify,
   libxml2,
   mate-desktop,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     dbus-glib
-    libXScrnSaver
+    libxscrnsaver
     libnotify
     mate-desktop
     mate-menus
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 2ddc3015e022..17a1026e2b07 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -22,7 +22,7 @@
       libxcomposite
       libxcursor
       xorg.libXtst
-      xorg.libXScrnSaver
+      libxscrnsaver
     ]
   );
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 067a6777908a..af8807f086d3 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -26,7 +26,7 @@
   libxkbfile,
   libpciaccess,
   libxcursor,
-  libXScrnSaver,
+  libxscrnsaver,
   libxrandr,
   libXtst,
   fontconfig,
@@ -382,7 +382,7 @@ qtModule (
 
       # X11 libs
       xrandr
-      libXScrnSaver
+      libxscrnsaver
       libxcursor
       libxrandr
       libpciaccess
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 85726285b0b3..7193f8127557 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -22,7 +22,7 @@
   libxkbfile,
   libpciaccess,
   libxcursor,
-  libXScrnSaver,
+  libxscrnsaver,
   libxrandr,
   libXtst,
   libxshmfence,
@@ -260,7 +260,7 @@ qtModule {
 
     # X11 libs
     xrandr
-    libXScrnSaver
+    libxscrnsaver
     libxcursor
     libxrandr
     libpciaccess
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 85c88693a91e..2b6ab2d6f581 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -75,7 +76,7 @@ let
       nss
       pango
       libx11
-      xorg.libXScrnSaver
+      libxscrnsaver
       libxcomposite
       libxcursor
       libxdamage
diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
index 7b4c9f481a9d..93ad0c86a695 100644
--- a/pkgs/games/fteqw/default.nix
+++ b/pkgs/games/fteqw/default.nix
@@ -16,7 +16,7 @@
   vulkan-headers,
   speex,
   libopus,
-  xorg,
+  libxscrnsaver,
   libxrandr,
   libxcursor,
   libGL,
@@ -48,7 +48,7 @@
         libopus
         libxrandr
         libxcursor
-        xorg.libXScrnSaver
+        libxscrnsaver
       ];
 
       postFixup = ''
diff --git a/pkgs/kde/frameworks/kidletime/default.nix b/pkgs/kde/frameworks/kidletime/default.nix
index 1fc517f20585..ccd0b7314aaf 100644
--- a/pkgs/kde/frameworks/kidletime/default.nix
+++ b/pkgs/kde/frameworks/kidletime/default.nix
@@ -2,7 +2,7 @@
   mkKdeDerivation,
   qtwayland,
   pkg-config,
-  xorg,
+  libxscrnsaver,
 }:
 mkKdeDerivation {
   pname = "kidletime";
@@ -10,6 +10,6 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtwayland
-    xorg.libXScrnSaver
+    libxscrnsaver
   ];
 }
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index e966e8407af7..2c2754f2458b 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxscrnsaver,
   libxrender,
   libxrandr,
   libxi,
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
     pango
     systemd
     libx11
-    xorg.libXScrnSaver
+    libxscrnsaver
     libxcomposite
     libxcursor
     libxdamage
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 494cc1de4f4b..6d5c120fed22 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38175,11 +38175,11 @@ with self;
     };
     buildInputs = [
       pkgs.libxext
-      pkgs.xorg.libXScrnSaver
+      pkgs.libxscrnsaver
       pkgs.libx11
     ];
     propagatedBuildInputs = [ InlineC ];
-    patchPhase = "sed -i -e 's,-L/usr/X11R6/lib/,-L${pkgs.libx11.out}/lib/ -L${pkgs.libxext.out}/lib/ -L${pkgs.xorg.libXScrnSaver}/lib/,' IdleTime.pm";
+    patchPhase = "sed -i -e 's,-L/usr/X11R6/lib/,-L${pkgs.libx11.out}/lib/ -L${pkgs.libxext.out}/lib/ -L${pkgs.libxscrnsaver}/lib/,' IdleTime.pm";
     meta = {
       description = "Get the idle time of X11";
       license = with lib.licenses; [
