From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libappindicator-gtk3: make alias for libappindicator
Date: Mon, 10 Aug 2026 20:34:34 +0000
Message-ID: <551259.patch.c7404c923286@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/c7404c9232864bbdd6d4843f494f64bf8126c567
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix               | 4 ++--
 .../networking/instant-messengers/discord/linux.nix         | 4 ++--
 .../networking/instant-messengers/franz/generic.nix         | 4 ++--
 pkgs/applications/networking/p2p/deluge/default.nix         | 4 ++--
 pkgs/by-name/_1/_1password-gui/linux.nix                    | 4 ++--
 pkgs/by-name/ai/airtame/package.nix                         | 4 ++--
 pkgs/by-name/at/atuin-desktop/package.nix                   | 4 ++--
 pkgs/by-name/au/autokey/package.nix                         | 4 ++--
 pkgs/by-name/bl/bloodhound/package.nix                      | 4 ++--
 pkgs/by-name/ci/citrix-workspace/package.nix                | 4 ++--
 pkgs/by-name/de/deej/package.nix                            | 4 ++--
 pkgs/by-name/dr/droidcam/package.nix                        | 4 ++--
 pkgs/by-name/el/electron-mail/package.nix                   | 2 +-
 pkgs/by-name/fe/feishu/package.nix                          | 4 ++--
 pkgs/by-name/ga/gajim/package.nix                           | 4 ++--
 pkgs/by-name/gc/gcdemu/package.nix                          | 4 ++--
 pkgs/by-name/gr/gromit-mpx/package.nix                      | 4 ++--
 pkgs/by-name/gs/gspeech/package.nix                         | 4 ++--
 pkgs/by-name/gw/gwe/package.nix                             | 4 ++--
 pkgs/by-name/ha/handbrake/package.nix                       | 4 ++--
 pkgs/by-name/he/hey-mail/package.nix                        | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/in/indicator-application-gtk3/package.nix      | 4 ++--
 pkgs/by-name/je/jetbrains-toolbox/package.nix               | 2 +-
 pkgs/by-name/ka/kazam/package.nix                           | 4 ++--
 pkgs/by-name/ke/keybase-gui/package.nix                     | 6 +++---
 pkgs/by-name/mu/murmure/package.nix                         | 4 ++--
 pkgs/by-name/mu/music-assistant-desktop/package.nix         | 6 +++---
 pkgs/by-name/on/onboard/package.nix                         | 4 ++--
 pkgs/by-name/pr/proton-vpn/linux.nix                        | 4 ++--
 pkgs/by-name/qb/qbz/package.nix                             | 3 +--
 pkgs/by-name/ra/radiotray-ng/package.nix                    | 4 ++--
 pkgs/by-name/re/remmina/package.nix                         | 4 ++--
 pkgs/by-name/sc/sc-controller/package.nix                   | 4 ++--
 pkgs/by-name/sc/screenkey/package.nix                       | 4 ++--
 pkgs/by-name/sh/shutter/package.nix                         | 4 ++--
 pkgs/by-name/si/simplenote/package.nix                      | 2 +-
 pkgs/by-name/sl/slack/linux.nix                             | 4 ++--
 pkgs/by-name/sy/systrayhelper/package.nix                   | 6 +++---
 pkgs/by-name/te/tetrd/package.nix                           | 2 --
 pkgs/by-name/tr/tribler/package.nix                         | 6 +++---
 pkgs/by-name/tr/trillian-im/package.nix                     | 4 ++--
 pkgs/by-name/ud/udiskie/package.nix                         | 4 ++--
 pkgs/by-name/ug/uget/package.nix                            | 4 ++--
 pkgs/by-name/ya/yad/package.nix                             | 4 ++--
 pkgs/development/haskell-modules/hackage-packages.nix       | 4 ++--
 pkgs/top-level/aliases.nix                                  | 1 +
 pkgs/top-level/all-packages.nix                             | 6 ++----
 pkgs/top-level/pkg-config/pkg-config-data.json              | 2 +-
 49 files changed, 94 insertions(+), 98 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 74ec1c8bbf5d..7d0703e47c08 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -19,7 +19,7 @@
   gtksourceview,
   kakasi,
   keybinder3,
-  libappindicator-gtk3,
+  libappindicator,
   libmodplug,
   librsvg,
   libsoup_3,
@@ -92,7 +92,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gtksourceview
     kakasi
     keybinder3
-    libappindicator-gtk3
+    libappindicator
     libmodplug
     libsoup_3
   ]
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index c8dfd4333b86..f7887a87a722 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -76,7 +76,7 @@
   libxkbcommon,
   pango,
   pipewire,
-  libappindicator-gtk3,
+  libappindicator,
   libdbusmenu,
   wayland,
   speechd-minimal,
@@ -134,7 +134,7 @@ let
         pango
         pipewire
         libxscrnsaver
-        libappindicator-gtk3
+        libappindicator
         libdbusmenu
         wayland
         ;
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 62462a150b08..6296e5301bb2 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -35,7 +35,7 @@
   xdg-utils,
   libgbm,
   libglvnd,
-  libappindicator-gtk3,
+  libappindicator,
   pipewire,
   libpulseaudio,
 }:
@@ -119,7 +119,7 @@ stdenv.mkDerivation (
       (lib.getLib stdenv.cc.cc)
       (lib.getLib udev)
       libnotify
-      libappindicator-gtk3
+      libappindicator
       pipewire
       libpulseaudio
     ];
diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 61cf8e96cfab..62074a71a0a3 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -5,7 +5,7 @@
   libtorrent-rasterbar,
   python3Packages,
   gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   glib,
   gobject-introspection,
   librsvg,
@@ -58,7 +58,7 @@ let
           gtk3
           gobject-introspection
           pygobject3
-          libappindicator-gtk3
+          libappindicator
         ];
 
       nativeBuildInputs = [
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index c2b1b4526021..3c1b0ce57696 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -29,7 +29,7 @@
   libxkbcommon,
   libxshmfence,
   libGL,
-  libappindicator-gtk3,
+  libappindicator,
   libgbm,
   nspr,
   nss,
@@ -93,7 +93,7 @@ stdenv.mkDerivation {
           libxkbcommon
           libxshmfence
           libGL
-          libappindicator-gtk3
+          libappindicator
           libgbm
           nspr
           nss
diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index 3bd77c7be6f4..1dd38809bce8 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -30,7 +30,7 @@
   libxcomposite,
   lib,
   libnotify,
-  libappindicator-gtk3,
+  libappindicator,
   systemd,
   pciutils,
 }:
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   runtimeDependencies = [
     (lib.getLib systemd)
     libnotify
-    libappindicator-gtk3
+    libappindicator
     pulseaudio
     pciutils
   ];
diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
index a375364af645..19f73fd2d716 100644
--- a/pkgs/by-name/at/atuin-desktop/package.nix
+++ b/pkgs/by-name/at/atuin-desktop/package.nix
@@ -14,7 +14,7 @@
 
   alsa-lib,
   glib-networking,
-  libappindicator-gtk3,
+  libappindicator,
   openssl,
   webkitgtk_4_1,
 }:
@@ -99,7 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     glib-networking
-    libappindicator-gtk3
+    libappindicator
     openssl
     webkitgtk_4_1
   ];
diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index 4722e7557404..b734fc3c961d 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -6,7 +6,7 @@
   gobject-introspection,
   imagemagick,
   gtksourceview3,
-  libappindicator-gtk3,
+  libappindicator,
   libnotify,
   xautomation,
   xwd,
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtksourceview3
-    libappindicator-gtk3
+    libappindicator
     libnotify
   ];
 
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index e9bac8137221..a51da69f4297 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -17,7 +17,7 @@
   glib,
   gtk3,
   libGL,
-  libappindicator-gtk3,
+  libappindicator,
   libdrm,
   libnotify,
   libpulseaudio,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libGL
-    libappindicator-gtk3
+    libappindicator
     libdrm
     libnotify
     libpulseaudio
diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index f3f0c2498c67..14a4860b6662 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -26,7 +26,7 @@
   krb5,
   lcms2,
   libGL,
-  libappindicator-gtk3,
+  libappindicator,
   libcanberra-gtk3,
   libcap,
   libcxx,
@@ -208,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
   runtimeDependencies = [
     glib
     glib-networking
-    libappindicator-gtk3
+    libappindicator
     libGL
     pcsclite
 
diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
index ba3080dfa39c..40d85927f8f1 100644
--- a/pkgs/by-name/de/deej/package.nix
+++ b/pkgs/by-name/de/deej/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   webkitgtk_4_1,
 }:
 
@@ -29,7 +29,7 @@ buildGoModule {
 
   buildInputs = [
     gtk3
-    libappindicator-gtk3
+    libappindicator
     webkitgtk_4_1
   ];
 
diff --git a/pkgs/by-name/dr/droidcam/package.nix b/pkgs/by-name/dr/droidcam/package.nix
index f99fa0692e9d..aa9113d11dee 100644
--- a/pkgs/by-name/dr/droidcam/package.nix
+++ b/pkgs/by-name/dr/droidcam/package.nix
@@ -8,7 +8,7 @@
   alsa-lib,
   speex,
   libusbmuxd,
-  libappindicator-gtk3,
+  libappindicator,
   pkg-config,
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     speex
     libusbmuxd
-    libappindicator-gtk3
+    libappindicator
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 965e6ad8746d..c394024677f8 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -62,7 +62,7 @@ let
 
     extraPkgs = pkgs: [
       pkgs.libsecret
-      pkgs.libappindicator-gtk3
+      pkgs.libappindicator
     ];
 
     passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 21c524cee8fe..e12300b96e3a 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -31,7 +31,7 @@
   libxrandr,
   libxrender,
   libxtst,
-  libappindicator-gtk3,
+  libappindicator,
   libcxx,
   libdbusmenu,
   libdrm,
@@ -106,7 +106,7 @@ let
     libxrandr
     libxrender
     libxtst
-    libappindicator-gtk3
+    libappindicator
     libcxx
     libdbusmenu
     libdrm
diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
index b8e701c5eaf9..b2d3fc057a7e 100644
--- a/pkgs/by-name/ga/gajim/package.nix
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -27,7 +27,7 @@
   enableUPnP ? true,
   gupnp-igd,
   enableAppIndicator ? true,
-  libappindicator-gtk3,
+  libappindicator,
   enableSoundNotifications ? true,
   gsound,
   extraPythonPackages ? ps: [ ],
@@ -71,7 +71,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ++ lib.optional enableSecrets libsecret
   ++ lib.optional enableSpelling libspelling
   ++ lib.optional enableUPnP gupnp-igd
-  ++ lib.optional enableAppIndicator libappindicator-gtk3
+  ++ lib.optional enableAppIndicator libappindicator
   ++ lib.optional enableSoundNotifications gsound;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gc/gcdemu/package.nix b/pkgs/by-name/gc/gcdemu/package.nix
index 86632141ea17..3f5a4b42df0c 100644
--- a/pkgs/by-name/gc/gcdemu/package.nix
+++ b/pkgs/by-name/gc/gcdemu/package.nix
@@ -8,7 +8,7 @@
   intltool,
   adwaita-icon-theme,
   gdk-pixbuf,
-  libappindicator-gtk3,
+  libappindicator,
   fetchurl,
   lib,
   writeScript,
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     libnotify
     adwaita-icon-theme
     gdk-pixbuf
-    libappindicator-gtk3
+    libappindicator
   ];
 
   propagatedBuildInputs = with python3Packages; [
diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 12d66df4ae31..0a4a5f316999 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   gtk3,
   glib,
-  libappindicator-gtk3,
+  libappindicator,
   libpthread-stubs,
   libxdmcp,
   libxkbcommon,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     glib
-    libappindicator-gtk3
+    libappindicator
     libpthread-stubs
     libxdmcp
     libxkbcommon
diff --git a/pkgs/by-name/gs/gspeech/package.nix b/pkgs/by-name/gs/gspeech/package.nix
index 0a4031ae22a2..38ee7d01a748 100644
--- a/pkgs/by-name/gs/gspeech/package.nix
+++ b/pkgs/by-name/gs/gspeech/package.nix
@@ -12,7 +12,7 @@
   librsvg,
   atk,
   libnotify,
-  libappindicator-gtk3,
+  libappindicator,
   gst_all_1,
   makeWrapper,
   picotts,
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     atk
     gettext
     libnotify
-    libappindicator-gtk3
+    libappindicator
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
diff --git a/pkgs/by-name/gw/gwe/package.nix b/pkgs/by-name/gw/gwe/package.nix
index 4b8640e6e163..6bbfb8d8ab6f 100644
--- a/pkgs/by-name/gw/gwe/package.nix
+++ b/pkgs/by-name/gw/gwe/package.nix
@@ -12,7 +12,7 @@
   python3,
   gtk3,
   libdazzle,
-  libappindicator-gtk3,
+  libappindicator,
   libnotify,
   linuxPackages,
 }:
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     libdazzle
-    libappindicator-gtk3
+    libappindicator
     libnotify
   ];
 
diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index fadb57ec8242..05dab8896487 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -75,7 +75,7 @@
   intltool,
   glib,
   gtk4,
-  libappindicator-gtk3,
+  libappindicator,
   libnotify,
   gst_all_1,
   dbus-glib,
@@ -310,7 +310,7 @@ let
       gst_all_1.gstreamer
       gtk4
       hicolor-icon-theme
-      libappindicator-gtk3
+      libappindicator
       libgudev
       libnotify
       udev
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 32092f429c36..b27c53b9cdbd 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -14,7 +14,7 @@
   libvpx,
   libxslt,
   libnotify,
-  libappindicator-gtk3,
+  libappindicator,
   libxkbcommon,
   libGL,
   wrapGAppsHook3,
@@ -57,7 +57,7 @@ let
     libvpx
     libxslt
     libnotify
-    libappindicator-gtk3
+    libappindicator
     libxkbcommon
     libGL
     atk
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index d4f97a31b95a..7f77bf6ac443 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -21,7 +21,7 @@
   libnotify,
   glib,
   gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   curl,
   writeShellScript,
   common-updater-scripts,
@@ -50,7 +50,7 @@ let
     libnotify
     glib
     gtk3
-    libappindicator-gtk3
+    libappindicator
     curl
     libxfixes
     libxscrnsaver
diff --git a/pkgs/by-name/in/indicator-application-gtk3/package.nix b/pkgs/by-name/in/indicator-application-gtk3/package.nix
index 47714b03fb73..c4ef783c7cc6 100644
--- a/pkgs/by-name/in/indicator-application-gtk3/package.nix
+++ b/pkgs/by-name/in/indicator-application-gtk3/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   libindicator,
   libdbusmenu-gtk3,
-  libappindicator-gtk3,
+  libappindicator,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     gtk3
     libindicator
     libdbusmenu-gtk3
-    libappindicator-gtk3
+    libappindicator
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 582c8ffcf1ae..399fb1df0b43 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -88,7 +88,7 @@ selectKernel {
         with pkgs;
         [
           icu
-          libappindicator-gtk3
+          libappindicator
         ]
         ++ appimageTools.defaultFhsEnvArgs.multiPkgs pkgs;
       runScript = "${src}/bin/jetbrains-toolbox --update-failed";
diff --git a/pkgs/by-name/ka/kazam/package.nix b/pkgs/by-name/ka/kazam/package.nix
index ab5de46ff6a2..b3dc5d713009 100644
--- a/pkgs/by-name/ka/kazam/package.nix
+++ b/pkgs/by-name/ka/kazam/package.nix
@@ -11,7 +11,7 @@
   keybinder3,
   intltool,
   libcanberra-gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   libpulseaudio,
   libgudev,
 }:
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gtk3
     libwnck
     keybinder3
-    libappindicator-gtk3
+    libappindicator
     libgudev
   ];
 
diff --git a/pkgs/by-name/ke/keybase-gui/package.nix b/pkgs/by-name/ke/keybase-gui/package.nix
index 9437a3315bed..df4bffcfc302 100644
--- a/pkgs/by-name/ke/keybase-gui/package.nix
+++ b/pkgs/by-name/ke/keybase-gui/package.nix
@@ -16,7 +16,7 @@
   gdk-pixbuf,
   glib,
   gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   libnotify,
   nspr,
   nss,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gsettings-desktop-schemas
     gtk3
-    libappindicator-gtk3
+    libappindicator
     libnotify
     nspr
     nss
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDependencies = [
     (lib.getLib udev)
-    libappindicator-gtk3
+    libappindicator
   ];
 
   dontBuild = true;
diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
index ea98f50f26d3..0b3f78e5135f 100644
--- a/pkgs/by-name/mu/murmure/package.nix
+++ b/pkgs/by-name/mu/murmure/package.nix
@@ -25,7 +25,7 @@
   pango,
   # linux-only:
   alsa-lib,
-  libappindicator-gtk3,
+  libappindicator,
   libx11,
   libxi,
   libxkbcommon,
@@ -99,7 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    libappindicator-gtk3
+    libappindicator
     libx11
     libxi
     libxkbcommon
diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 4adc40da5233..55bcc6a66ff7 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -23,7 +23,7 @@
   atk,
   dbus,
   glib-networking,
-  libappindicator-gtk3,
+  libappindicator,
   llvmPackages,
   pulseaudio,
   gtk3,
@@ -85,7 +85,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     atk
     dbus
     glib-networking
-    libappindicator-gtk3
+    libappindicator
     pulseaudio
     gtk3
     webkitgtk_4_1
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libappindicator-gtk3 ]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libappindicator ]}"
     )
   '';
 
diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 3a001939deee..8ed8bac1fb9a 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -17,7 +17,7 @@
   hunspellDicts,
   intltool,
   isocodes,
-  libappindicator-gtk3,
+  libappindicator,
   libcanberra-gtk3,
   mousetweaks,
   udev,
@@ -88,7 +88,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gtk3
     hunspell
     isocodes
-    libappindicator-gtk3
+    libappindicator
     libcanberra-gtk3
     libxkbcommon
     mousetweaks
diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 15e9bea8e78d..48ff8f371143 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -4,7 +4,7 @@
   python3Packages,
   fetchFromGitHub,
   gobject-introspection,
-  libappindicator-gtk3,
+  libappindicator,
   libayatana-appindicator,
   libnotify,
   wrapGAppsHook4,
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optionals withIndicator [
     # Adds AppIndicator3 namespace
-    libappindicator-gtk3
+    libappindicator
     # Adds AyatanaAppIndicator3 namespace
     libayatana-appindicator
   ];
diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
index 3831aa8ee7dd..763f8b914e8c 100644
--- a/pkgs/by-name/qb/qbz/package.nix
+++ b/pkgs/by-name/qb/qbz/package.nix
@@ -7,7 +7,6 @@
   glib-networking,
   lib,
   libappindicator,
-  libappindicator-gtk3,
   libayatana-appindicator,
   llvmPackages,
   makeWrapper,
@@ -60,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     alsa-lib
-    libappindicator-gtk3
+    libappindicator
     openssl
     webkitgtk_4_1
   ];
diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index 12c9744e29fc..e1149c3c17c0 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -15,7 +15,7 @@
   glibmm,
   gsettings-desktop-schemas,
   hicolor-icon-theme,
-  libappindicator-gtk3,
+  libappindicator,
   libnotify,
   libxdg_basedir,
   wxwidgets_3_2,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     glibmm
     hicolor-icon-theme
     gsettings-desktop-schemas
-    libappindicator-gtk3
+    libappindicator
     libnotify
     libxdg_basedir
     lsb-release
diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 6d9a3c66bed6..7cfef8b42912 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -21,7 +21,7 @@
   gnutls,
   pcre2,
   libdbusmenu-gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   libvncserver,
   libpthread-stubs,
   libxdmcp,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     fuse3
-    libappindicator-gtk3
+    libappindicator
     libdbusmenu-gtk3
     wayland
   ]
diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index 0e0432205bf8..a11bff9d50b6 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -6,7 +6,7 @@
   wrapGAppsHook3,
   gtk3,
   gobject-introspection,
-  libappindicator-gtk3,
+  libappindicator,
   librsvg,
   bluez,
   linuxHeaders,
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libappindicator-gtk3
+    libappindicator
     librsvg
   ];
 
diff --git a/pkgs/by-name/sc/screenkey/package.nix b/pkgs/by-name/sc/screenkey/package.nix
index 48d8f98ff876..e809dbfe79f7 100644
--- a/pkgs/by-name/sc/screenkey/package.nix
+++ b/pkgs/by-name/sc/screenkey/package.nix
@@ -6,7 +6,7 @@
   libx11,
   gobject-introspection,
   gtk3,
-  libappindicator-gtk3,
+  libappindicator,
   slop,
   python3,
 }:
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libappindicator-gtk3
+    libappindicator
   ];
 
   build-system = with python3.pkgs; [ setuptools ];
diff --git a/pkgs/by-name/sh/shutter/package.nix b/pkgs/by-name/sh/shutter/package.nix
index 78135dd6fddc..767ad39edeeb 100644
--- a/pkgs/by-name/sh/shutter/package.nix
+++ b/pkgs/by-name/sh/shutter/package.nix
@@ -10,7 +10,7 @@
   hicolor-icon-theme,
   procps,
   libwnck,
-  libappindicator-gtk3,
+  libappindicator,
   xdg-utils,
 }:
 
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     librsvg
     libwnck
-    libappindicator-gtk3
+    libappindicator
     hicolor-icon-theme
   ]
   ++ perlModules;
diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index f711f1b9b0ab..7e8c6a74b763 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -32,7 +32,7 @@ appimageTools.wrapType2 {
     pkgs: with pkgs; [
       libsecret
       libnotify
-      libappindicator-gtk3
+      libappindicator
     ];
 
   desktopItems = [
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index d6b652bc19a0..76bda8c2438a 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -25,7 +25,7 @@
   glib,
   gtk3,
   libGL,
-  libappindicator-gtk3,
+  libappindicator,
   libdrm,
   libnotify,
   libpulseaudio,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
       glib
       gtk3
       libGL
-      libappindicator-gtk3
+      libappindicator
       libdrm
       libnotify
       libpulseaudio
diff --git a/pkgs/by-name/sy/systrayhelper/package.nix b/pkgs/by-name/sy/systrayhelper/package.nix
index 2e940e34fc60..d7e4568e20da 100644
--- a/pkgs/by-name/sy/systrayhelper/package.nix
+++ b/pkgs/by-name/sy/systrayhelper/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   pkg-config,
-  libappindicator-gtk3,
+  libappindicator,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -32,9 +32,9 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     pkg-config
-    libappindicator-gtk3
+    libappindicator
   ];
-  buildInputs = [ libappindicator-gtk3 ];
+  buildInputs = [ libappindicator ];
 
   doCheck = false; # Display required
 
diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index 2f0640e3445f..85b7bd4ecf77 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -17,7 +17,6 @@
   re2,
   snappy,
   libnotify,
-  libappindicator-gtk3,
   libappindicator,
   udev,
   libgbm,
@@ -57,7 +56,6 @@ stdenv.mkDerivation rec {
     re2
     snappy
     libnotify
-    libappindicator-gtk3
     libappindicator
     udev
     libgbm
diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index ffb679a854ff..ee8fc1ca8615 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -6,7 +6,7 @@
   buildNpmPackage,
   nodejs_24,
   wrapGAppsHook3,
-  libappindicator-gtk3,
+  libappindicator,
 }:
 let
   version = "8.2.3-unstable-2025-10-14";
@@ -82,7 +82,7 @@ python3.pkgs.buildPythonApplication {
     sphinx-rtd-theme
     astroid
     # tray icon deps
-    libappindicator-gtk3
+    libappindicator
     # test phase requirements
     pytestCheckHook
   ];
@@ -120,7 +120,7 @@ python3.pkgs.buildPythonApplication {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [ libappindicator-gtk3 ]}"
+      --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [ libappindicator ]}"
     )
   '';
 
diff --git a/pkgs/by-name/tr/trillian-im/package.nix b/pkgs/by-name/tr/trillian-im/package.nix
index c86079475646..cea912f0a071 100644
--- a/pkgs/by-name/tr/trillian-im/package.nix
+++ b/pkgs/by-name/tr/trillian-im/package.nix
@@ -17,7 +17,7 @@
   librsvg,
   libzip,
   openssl,
-  libappindicator-gtk3,
+  libappindicator,
 }:
 
 stdenv.mkDerivation rec {
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     librsvg
     libzip
     openssl
-    libappindicator-gtk3
+    libappindicator
   ];
 
   dontUnpack = true;
diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 357422c54606..b1034233a818 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -6,7 +6,7 @@
   gtk3,
   installShellFiles,
   keyutils,
-  libappindicator-gtk3,
+  libappindicator,
   libnotify,
   librsvg,
   python3Packages,
@@ -55,7 +55,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libappindicator-gtk3
+    libappindicator
     libnotify
     librsvg # SVG icons
     udisks
diff --git a/pkgs/by-name/ug/uget/package.nix b/pkgs/by-name/ug/uget/package.nix
index c23e5cda8e4a..9ec4e4a5980f 100644
--- a/pkgs/by-name/ug/uget/package.nix
+++ b/pkgs/by-name/ug/uget/package.nix
@@ -7,7 +7,7 @@
   openssl,
   curl,
   libnotify,
-  libappindicator-gtk3,
+  libappindicator,
   gst_all_1,
   gtk3,
   dconf,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     curl
     libnotify
-    libappindicator-gtk3
+    libappindicator
     gtk3
     (lib.getLib dconf)
   ]
diff --git a/pkgs/by-name/ya/yad/package.nix b/pkgs/by-name/ya/yad/package.nix
index 39fff868cf82..52a921e783a0 100644
--- a/pkgs/by-name/ya/yad/package.nix
+++ b/pkgs/by-name/ya/yad/package.nix
@@ -9,7 +9,7 @@
   gspell,
   gtk3,
   gtksourceview,
-  libappindicator-gtk3,
+  libappindicator,
   netpbm,
   webkitgtk_4_1,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     gspell
     gtk3
     gtksourceview
-    libappindicator-gtk3
+    libappindicator
     webkitgtk_4_1
   ];
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 03e607799d77..6faa64f920c8 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -304694,7 +304694,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libappindicator-gtk2; };
+  ) { libappindicator-gtk2 = null; };
 
   happindicator3 = callPackage (
     {
@@ -304721,7 +304721,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libappindicator-gtk3; };
+  ) { libappindicator-gtk3 = null; };
 
   happlets = callPackage (
     {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8723f305c69d..bda994ec4ed1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1257,6 +1257,7 @@ mapAliases {
   lfe = warnAlias "'lfe' is deprecated in favor of using the beamPackages sets. Use 'beam27Packages.lfe' instead." beam27Packages.lfe; # added 2026-06-15
   lfs = throw "'lfs' has been renamed to/replaced by 'dysk'"; # Converted to throw 2025-10-27
   libappindicator-gtk2 = throw "'libappindicator-gtk2' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-10
+  libappindicator-gtk3 = libappindicator; # Added 2026-08-10
   libAppleWM = libapplewm; # Added 2026-02-04
   libast = throw "'libast' has been removed due to lack of maintenance upstream."; # Added 2025-06-09
   libayatana-appindicator-gtk3 = throw "'libayatana-appindicator-gtk3' has been renamed to/replaced by 'libayatana-appindicator'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e2f9ee4bda7..9faeb6432d9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5924,8 +5924,6 @@ with pkgs;
 
   lcms = lcms2;
 
-  libappindicator-gtk3 = libappindicator;
-
   libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
   libbassmidi = (callPackage ../development/libraries/audio/libbass { }).bassmidi;
@@ -9159,7 +9157,7 @@ with pkgs;
   quodlibet = callPackage ../applications/audio/quodlibet {
     kakasi = null;
     keybinder3 = null;
-    libappindicator-gtk3 = null;
+    libappindicator = null;
     libmodplug = null;
   };
 
@@ -9178,7 +9176,7 @@ with pkgs;
     inherit gtksourceview;
     kakasi = kakasi;
     keybinder3 = keybinder3;
-    libappindicator-gtk3 = libappindicator-gtk3;
+    libappindicator = libappindicator;
     libmodplug = libmodplug;
     tag = "-full";
     withDbusPython = true;
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 6f2dd02437bc..e51a5cb41449 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -133,7 +133,7 @@
     },
     "appindicator3-0.1": {
       "attrPath": [
-        "libappindicator-gtk3"
+        "libappindicator"
       ]
     },
     "bzip2": {
