From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxwidgets_3_{1,2}: rename from wxGTK3{1,2}
Date: Thu, 12 Feb 2026 09:29:04 +0000
Message-ID: <489736.patch.62efab0dada7@nixpkgs.nixlore.dev>
In-Reply-To: <489736@nixpkgs.nixlore.dev>
References: <489736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489736/commits/62efab0dada7d38f14f7147bdd6c350780e9af10
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 nixos/modules/programs/ccache.nix             |   2 +-
 pkgs/applications/audio/espeak/edit.nix       |   4 +-
 pkgs/applications/misc/opencpn/default.nix    |   4 +-
 pkgs/applications/radio/limesuite/default.nix |   4 +-
 pkgs/by-name/ae/aegisub/package.nix           |   6 +-
 pkgs/by-name/am/amule/package.nix             |   4 +-
 pkgs/by-name/as/asc/package.nix               |   4 +-
 pkgs/by-name/au/audacity/package.nix          |   4 +-
 pkgs/by-name/ba/bambu-studio/package.nix      |   4 +-
 pkgs/by-name/bo/bochs/package.nix             |   4 +-
 pkgs/by-name/bo/boinc/package.nix             |   4 +-
 pkgs/by-name/bo/bossa/package.nix             |   4 +-
 pkgs/by-name/ce/cemu/package.nix              |   6 +-
 pkgs/by-name/co/codeblocks/package.nix        |   4 +-
 pkgs/by-name/co/comical/package.nix           |   4 +-
 pkgs/by-name/cu/cubicsdr/package.nix          |   4 +-
 pkgs/by-name/da/darkradiant/package.nix       |   6 +-
 pkgs/by-name/dv/dvdstyler/package.nix         |   4 +-
 pkgs/by-name/el/electricsheep/package.nix     |   4 +-
 pkgs/by-name/es/espanso/package.nix           |   6 +-
 pkgs/by-name/fa/far2l/package.nix             |   4 +-
 pkgs/by-name/fi/filezilla/package.nix         |   4 +-
 pkgs/by-name/fi/fityk/package.nix             |   6 +-
 pkgs/by-name/fl/flamerobin/package.nix        |   4 +-
 pkgs/by-name/fr/freedv/package.nix            |   4 +-
 pkgs/by-name/fr/freqtweak/package.nix         |   4 +-
 pkgs/by-name/fs/fsg/package.nix               |   6 +-
 pkgs/by-name/ga/gambit-project/package.nix    |   6 +-
 pkgs/by-name/go/golly/package.nix             |   6 +-
 pkgs/by-name/gr/grandorgue/package.nix        |   4 +-
 pkgs/by-name/gr/grass/package.nix             |   4 +-
 pkgs/by-name/hu/hugin/package.nix             |   4 +-
 pkgs/by-name/ki/kicad/package.nix             |   4 +-
 pkgs/by-name/le/lenmus/package.nix            |   4 +-
 pkgs/by-name/me/mediainfo-gui/package.nix     |   4 +-
 pkgs/by-name/me/megaglest/package.nix         |   6 +-
 pkgs/by-name/mm/mmex/package.nix              |   6 +-
 pkgs/by-name/mu/multivnc/package.nix          |   4 +-
 pkgs/by-name/od/odamex/package.nix            |   4 +-
 pkgs/by-name/or/orca-slicer/package.nix       |   4 +-
 pkgs/by-name/pc/pcem/package.nix              |   4 +-
 pkgs/by-name/ph/phd2/package.nix              |   4 +-
 pkgs/by-name/pl/plplot/package.nix            |   4 +-
 pkgs/by-name/po/poedit/package.nix            |   4 +-
 pkgs/by-name/pr/prusa-slicer/package.nix      |   4 +-
 pkgs/by-name/pt/pterm/package.nix             |   4 +-
 pkgs/by-name/pw/pwsafe/package.nix            |   6 +-
 pkgs/by-name/ra/radiotray-ng/package.nix      |   4 +-
 pkgs/by-name/ra/rapidsvn/package.nix          |   4 +-
 pkgs/by-name/re/rehex/package.nix             |   4 +-
 pkgs/by-name/sa/saga/package.nix              |   4 +-
 pkgs/by-name/sc/scorched3d/package.nix        |   4 +-
 pkgs/by-name/sl/slade-unstable/package.nix    |   8 +-
 pkgs/by-name/sl/slade/package.nix             |   8 +-
 pkgs/by-name/so/sooperlooper/package.nix      |   4 +-
 pkgs/by-name/so/sound-of-sorting/package.nix  |   4 +-
 pkgs/by-name/sp/spatialite-gui/package.nix    |   4 +-
 pkgs/by-name/sp/spek/package.nix              |   4 +-
 pkgs/by-name/su/super-slicer/package.nix      |   8 +-
 pkgs/by-name/su/survex/package.nix            |   6 +-
 pkgs/by-name/te/tenacity/package.nix          |   4 +-
 pkgs/by-name/th/therion/package.nix           |   4 +-
 pkgs/by-name/tq/tqsl/package.nix              |   4 +-
 pkgs/by-name/tr/treesheets/package.nix        |   4 +-
 pkgs/by-name/uc/ucblogo/package.nix           |   4 +-
 pkgs/by-name/ur/urbackup-client/package.nix   |   4 +-
 pkgs/by-name/ut/ut1999/package.nix            |   4 +-
 pkgs/by-name/vb/vbam/package.nix              |   4 +-
 pkgs/by-name/ve/veracrypt/package.nix         |   4 +-
 ...-fix-assertion-using-hide-in-destroy.patch |  43 ---
 .../wxGTK31/0002-support-webkitgtk-41.patch   | 318 ------------------
 pkgs/by-name/wx/wxGTK31/package.nix           | 139 --------
 pkgs/by-name/wx/wxGTK32/package.nix           | 163 ---------
 pkgs/by-name/wx/wxc/package.nix               |   6 +-
 pkgs/by-name/wx/wxformbuilder/package.nix     |   4 +-
 pkgs/by-name/wx/wxhexeditor/package.nix       |   4 +-
 pkgs/by-name/wx/wxmacmolplt/package.nix       |   4 +-
 pkgs/by-name/wx/wxsqlite3/package.nix         |   4 +-
 pkgs/by-name/wx/wxsqliteplus/package.nix      |   4 +-
 pkgs/by-name/wx/wxsvg/package.nix             |   6 +-
 ...-fix-assertion-using-hide-in-destroy.patch |  43 +++
 .../0002-support-webkitgtk-41.patch           | 318 ++++++++++++++++++
 pkgs/by-name/wx/wxwidgets_3_1/package.nix     | 139 ++++++++
 pkgs/by-name/wx/wxwidgets_3_2/package.nix     | 163 +++++++++
 pkgs/by-name/xc/xchm/package.nix              |   8 +-
 pkgs/by-name/xm/xmlcopyeditor/package.nix     |   4 +-
 pkgs/by-name/xy/xylib/package.nix             |   6 +-
 pkgs/by-name/ze/zeroad-unwrapped/package.nix  |   4 +-
 pkgs/by-name/zo/zod/package.nix               |   4 +-
 .../haskell-modules/configuration-nix.nix     |   4 +-
 .../interpreters/erlang/generic-builder.nix   |   6 +-
 .../interpreters/gnudatalanguage/default.nix  |   4 +-
 pkgs/games/spring/springlobby.nix             |   4 +-
 pkgs/servers/klipper/klipper-firmware.nix     |   4 +-
 pkgs/tools/graphics/gnuplot/default.nix       |   4 +-
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   4 +-
 pkgs/top-level/perl-packages.nix              |   2 +-
 pkgs/top-level/python-packages.nix            |   2 +-
 99 files changed, 866 insertions(+), 864 deletions(-)
 delete mode 100644 pkgs/by-name/wx/wxGTK31/0001-fix-assertion-using-hide-in-destroy.patch
 delete mode 100644 pkgs/by-name/wx/wxGTK31/0002-support-webkitgtk-41.patch
 delete mode 100644 pkgs/by-name/wx/wxGTK31/package.nix
 delete mode 100644 pkgs/by-name/wx/wxGTK32/package.nix
 create mode 100644 pkgs/by-name/wx/wxwidgets_3_1/0001-fix-assertion-using-hide-in-destroy.patch
 create mode 100644 pkgs/by-name/wx/wxwidgets_3_1/0002-support-webkitgtk-41.patch
 create mode 100644 pkgs/by-name/wx/wxwidgets_3_1/package.nix
 create mode 100644 pkgs/by-name/wx/wxwidgets_3_2/package.nix

diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
index c758831c759e..4f6b5259afb9 100644
--- a/nixos/modules/programs/ccache.nix
+++ b/nixos/modules/programs/ccache.nix
@@ -23,7 +23,7 @@ in
       description = "Nix top-level packages to be compiled using CCache";
       default = [ ];
       example = [
-        "wxGTK32"
+        "wxwidgets_3_2"
         "ffmpeg"
         "libav_all"
       ];
diff --git a/pkgs/applications/audio/espeak/edit.nix b/pkgs/applications/audio/espeak/edit.nix
index abb59307d08e..13d31d066065 100644
--- a/pkgs/applications/audio/espeak/edit.nix
+++ b/pkgs/applications/audio/espeak/edit.nix
@@ -5,7 +5,7 @@
   pkg-config,
   unzip,
   portaudio,
-  wxGTK32,
+  wxwidgets_3_2,
   sox,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     portaudio
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   # TODO:
diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 08f2bf8bc401..1ae9cdb2a8ec 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -42,7 +42,7 @@
   sqlite,
   tinyxml,
   util-linux,
-  wxGTK32,
+  wxwidgets_3_2,
   libxtst,
   libxdmcp,
   xz,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     rapidjson
     sqlite
     tinyxml
-    wxGTK32
+    wxwidgets_3_2
     xz
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
index 4ff9ef72b682..c36c9c9e371a 100644
--- a/pkgs/applications/radio/limesuite/default.nix
+++ b/pkgs/applications/radio/limesuite/default.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   sqlite,
-  wxGTK32,
+  wxwidgets_3_2,
   libusb1,
   soapysdr,
   mesa_glu,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     fltk
     libx11
     mesa_glu
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 2f6110a33b19..0e9452051f49 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -28,7 +28,7 @@
   python3,
   stdenv,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
   zlib,
   # Boolean guard flags
   alsaSupport ? stdenv.hostPlatform.isLinux,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     python3
-    wxGTK32
+    wxwidgets_3_2
     wrapGAppsHook3
   ];
 
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libass
     libuchardet
-    wxGTK32
+    wxwidgets_3_2
     zlib
   ]
   ++ lib.optionals alsaSupport [ alsa-lib ]
diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index 92704f390d0b..680b56d16165 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -10,7 +10,7 @@
   lib,
   cmake,
   zlib,
-  wxGTK32,
+  wxwidgets_3_2,
   perl,
   cryptopp,
   libupnp,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     zlib
-    wxGTK32
+    wxwidgets_3_2
     perl
     cryptopp.dev
     libupnp
diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
index cad2d9710a09..c28bd20cd0ef 100644
--- a/pkgs/by-name/as/asc/package.nix
+++ b/pkgs/by-name/as/asc/package.nix
@@ -12,7 +12,7 @@
   expat,
   freetype,
   libjpeg,
-  wxGTK32,
+  wxwidgets_3_2,
   lua,
   perl,
   pkg-config,
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     expat
     freetype
     libjpeg
-    wxGTK32
+    wxwidgets_3_2
     lua
     perl
     zlib
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 9dd69e2093b0..272310aadca4 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -49,7 +49,7 @@
   libxkbcommon,
   util-linux,
   wavpack,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   libpng,
   libjpeg,
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     twolame
     portaudio
     wavpack
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib # for portaudio
diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index 90a9dd160407..a4ef61e672d8 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -36,13 +36,13 @@
   systemd,
   onetbb,
   webkitgtk_4_1,
-  wxGTK31,
+  wxwidgets_3_1,
   libx11,
   withSystemd ? stdenv.hostPlatform.isLinux,
 }:
 let
   wxGTK' =
-    (wxGTK31.override {
+    (wxwidgets_3_1.override {
       withCurl = true;
       withPrivateFonts = true;
       withWebKit = true;
diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
index 6b8ff52a4150..d4026a16cfa4 100644
--- a/pkgs/by-name/bo/bochs/package.nix
+++ b/pkgs/by-name/bo/bochs/package.nix
@@ -16,7 +16,7 @@
   readline,
   stdenv,
   wget,
-  wxGTK32,
+  wxwidgets_3_2,
   # Boolean flags
   enableSDL2 ? true,
   enableTerm ? true,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableWx [
     gtk3
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ lib.optionals enableX11 [
     libGL
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
index d9c277633124..1b170dfb5137 100644
--- a/pkgs/by-name/bo/boinc/package.nix
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -14,7 +14,7 @@
   libglut,
   libjpeg,
   libtool,
-  wxGTK32,
+  wxwidgets_3_2,
   libxcb-util,
   sqlite,
   gtk3,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libxi
     libglut
     libjpeg
-    wxGTK32
+    wxwidgets_3_2
     gtk3
     libxscrnsaver
     libnotify
diff --git a/pkgs/by-name/bo/bossa/package.nix b/pkgs/by-name/bo/bossa/package.nix
index e1665d6d1ef6..72b7f2a9a18b 100644
--- a/pkgs/by-name/bo/bossa/package.nix
+++ b/pkgs/by-name/bo/bossa/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  wxGTK32,
+  wxwidgets_3_2,
   libx11,
   readline,
   fetchpatch,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ bin2c ];
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     libx11
     readline
   ];
diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 912859780604..6d8efb1d6395 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -32,7 +32,7 @@
   wayland,
   wayland-scanner,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
   zarchive,
   bluez,
 }:
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
     ninja
     pkg-config
-    wxGTK32
+    wxwidgets_3_2
     wayland-scanner
   ];
 
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     rapidjson
     vulkan-headers
     wayland
-    wxGTK32
+    wxwidgets_3_2
     zarchive
     bluez
   ];
diff --git a/pkgs/by-name/co/codeblocks/package.nix b/pkgs/by-name/co/codeblocks/package.nix
index ef647155ab38..f9deb48f9f77 100644
--- a/pkgs/by-name/co/codeblocks/package.nix
+++ b/pkgs/by-name/co/codeblocks/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   file,
   zip,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   contribPlugins ? false,
   hunspell,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     gtk3
   ]
   ++ lib.optionals contribPlugins [
diff --git a/pkgs/by-name/co/comical/package.nix b/pkgs/by-name/co/comical/package.nix
index 12b60ba5c3f9..789288f68988 100644
--- a/pkgs/by-name/co/comical/package.nix
+++ b/pkgs/by-name/co/comical/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   hexdump,
-  wxGTK32,
+  wxwidgets_3_2,
   zlib,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     zlib
   ];
 
diff --git a/pkgs/by-name/cu/cubicsdr/package.nix b/pkgs/by-name/cu/cubicsdr/package.nix
index 45865b47e42b..f7a4e54aab96 100644
--- a/pkgs/by-name/cu/cubicsdr/package.nix
+++ b/pkgs/by-name/cu/cubicsdr/package.nix
@@ -12,7 +12,7 @@
   liquid-dsp,
   pkg-config,
   soapysdr-with-plugins,
-  wxGTK32,
+  wxwidgets_3_2,
   enableDigitalLab ? false,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     hamlib
     liquid-dsp
     soapysdr-with-plugins
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio
diff --git a/pkgs/by-name/da/darkradiant/package.nix b/pkgs/by-name/da/darkradiant/package.nix
index 00ca5bd6ee82..25f7f9f17809 100644
--- a/pkgs/by-name/da/darkradiant/package.nix
+++ b/pkgs/by-name/da/darkradiant/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   zlib,
   libjpeg,
-  wxGTK32,
+  wxwidgets_3_2,
   libxml2,
   libsigcxx,
   libpng,
@@ -41,14 +41,14 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     asciidoctor
     wrapGAppsHook3
-    wxGTK32
+    wxwidgets_3_2
     installShellFiles
   ];
 
   buildInputs = [
     zlib
     libjpeg
-    wxGTK32
+    wxwidgets_3_2
     libxml2
     libsigcxx
     libpng
diff --git a/pkgs/by-name/dv/dvdstyler/package.nix b/pkgs/by-name/dv/dvdstyler/package.nix
index 23c861c75303..c0eb99d0dbb0 100644
--- a/pkgs/by-name/dv/dvdstyler/package.nix
+++ b/pkgs/by-name/dv/dvdstyler/package.nix
@@ -18,7 +18,7 @@
   libjpeg,
   pkg-config,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
   wxsvg,
   xine-ui,
   xmlto,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libexif
     libjpeg
     wxsvg
-    wxGTK32
+    wxwidgets_3_2
     xine-ui
   ]
   ++ optionals dvdisasterSupport [ dvdisaster ]
diff --git a/pkgs/by-name/el/electricsheep/package.nix b/pkgs/by-name/el/electricsheep/package.nix
index 41ec4b9f9227..82419173a056 100644
--- a/pkgs/by-name/el/electricsheep/package.nix
+++ b/pkgs/by-name/el/electricsheep/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  wxGTK32,
+  wxwidgets_3_2,
   ffmpeg,
   lua5_1,
   curl,
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     ffmpeg
     lua5_1
     curl
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 84130cbcb7aa..caadde2007af 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -18,7 +18,7 @@
   xdotool,
   setxkbmap,
   wl-clipboard,
-  wxGTK32,
+  wxwidgets_3_2,
   makeWrapper,
   securityWrapperPath ? null,
   nix-update-script,
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extra-cmake-modules
     pkg-config
     makeWrapper
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   # Ref: https://github.com/espanso/espanso/blob/78df1b704fe2cc5ea26f88fdc443b6ae1df8a989/scripts/build_binary.rs#LL49C3-L62C4
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libpng
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     openssl
diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 764eb5252960..ea771b7d03cd 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -21,7 +21,7 @@
   withTTYX ? true,
   libx11,
   withGUI ? true,
-  wxGTK32,
+  wxwidgets_3_2,
   withUCD ? true,
   libuchardet,
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     lib.optional withTTYX libx11
-    ++ lib.optional withGUI wxGTK32
+    ++ lib.optional withGUI wxwidgets_3_2
     ++ lib.optional withUCD libuchardet
     ++ lib.optionals withColorer [
       spdlog
diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 45c0920272a2..66ba7117e39e 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -15,7 +15,7 @@
   tinyxml,
   boost,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   xdg-utils,
 }:
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     pugixml
     sqlite
     tinyxml
-    wxGTK32
+    wxwidgets_3_2
     gtk3
     xdg-utils
   ];
diff --git a/pkgs/by-name/fi/fityk/package.nix b/pkgs/by-name/fi/fityk/package.nix
index 670a46b802b2..49eaf2911318 100644
--- a/pkgs/by-name/fi/fityk/package.nix
+++ b/pkgs/by-name/fi/fityk/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  wxGTK32,
+  wxwidgets_3_2,
   boost186,
   lua,
   zlib,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     swig
   ];
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     boost186
     lua
     zlib
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-wx-config=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
+    "--with-wx-config=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
diff --git a/pkgs/by-name/fl/flamerobin/package.nix b/pkgs/by-name/fl/flamerobin/package.nix
index 139dbd765ab3..924b04ae060f 100644
--- a/pkgs/by-name/fl/flamerobin/package.nix
+++ b/pkgs/by-name/fl/flamerobin/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  wxGTK32,
+  wxwidgets_3_2,
   boost,
   firebird,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     boost
     firebird
   ];
diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index a5d3af69c2d3..99d631b9ad1e 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -20,7 +20,7 @@
   portaudio,
   speexdsp,
   hamlib_4,
-  wxGTK32,
+  wxwidgets_3_2,
   dbus,
   apple-sdk_15,
   nix-update-script,
@@ -135,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     lpcnet
     speexdsp
     hamlib_4
-    wxGTK32
+    wxwidgets_3_2
     python3.pkgs.numpy
   ]
   ++ (
diff --git a/pkgs/by-name/fr/freqtweak/package.nix b/pkgs/by-name/fr/freqtweak/package.nix
index cc2012671fe3..7e28bd00420a 100644
--- a/pkgs/by-name/fr/freqtweak/package.nix
+++ b/pkgs/by-name/fr/freqtweak/package.nix
@@ -9,7 +9,7 @@
   libjack2,
   libsigcxx,
   libxml2,
-  wxGTK32,
+  wxwidgets_3_2,
 
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     libjack2
     libsigcxx
     libxml2
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/fs/fsg/package.nix b/pkgs/by-name/fs/fsg/package.nix
index d99f163a996b..cb53200d534c 100644
--- a/pkgs/by-name/fs/fsg/package.nix
+++ b/pkgs/by-name/fs/fsg/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libGLU,
   libGL,
-  wxGTK32,
+  wxwidgets_3_2,
   libx11,
   xorgproto,
   runtimeShell,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   # use correct wx-config for cross-compiling
   postPatch = ''
     substituteInPlace makefile \
-      --replace-fail 'wx-config' "${lib.getExe' wxGTK32 "wx-config"}"
+      --replace-fail 'wx-config' "${lib.getExe' wxwidgets_3_2 "wx-config"}"
   '';
 
   hardeningDisable = [ "format" ];
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     glib
     libGLU
     libGL
-    wxGTK32
+    wxwidgets_3_2
     libx11
     xorgproto
   ];
diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
index 80cfcce53714..deee39bcd247 100644
--- a/pkgs/by-name/ga/gambit-project/package.nix
+++ b/pkgs/by-name/ga/gambit-project/package.nix
@@ -3,7 +3,7 @@
   autoreconfHook,
   fetchFromGitHub,
   stdenv,
-  wxGTK31,
+  wxwidgets_3_1,
   withGui ? true,
 }:
 
@@ -18,9 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xoFtqPUC/qLrlEewIPeDmOH7rWMB+ak5CdVlH5t84MY=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ] ++ lib.optional withGui wxGTK31;
+  nativeBuildInputs = [ autoreconfHook ] ++ lib.optional withGui wxwidgets_3_1;
 
-  buildInputs = lib.optional withGui wxGTK31;
+  buildInputs = lib.optional withGui wxwidgets_3_1;
 
   strictDeps = true;
 
diff --git a/pkgs/by-name/go/golly/package.nix b/pkgs/by-name/go/golly/package.nix
index e6b1c27668c1..b694632a2853 100644
--- a/pkgs/by-name/go/golly/package.nix
+++ b/pkgs/by-name/go/golly/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
   python3,
   zlib,
   libGLU,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     python3
     zlib
     libGLU
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     "CXX=${stdenv.cc.targetPrefix}c++"
     "CXXC=${stdenv.cc.targetPrefix}c++"
     "LD=${stdenv.cc.targetPrefix}c++"
-    "WX_CONFIG=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
+    "WX_CONFIG=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/gr/grandorgue/package.nix b/pkgs/by-name/gr/grandorgue/package.nix
index f599a2f592fa..16dc89c16c76 100644
--- a/pkgs/by-name/gr/grandorgue/package.nix
+++ b/pkgs/by-name/gr/grandorgue/package.nix
@@ -9,7 +9,7 @@
   alsa-lib,
   zlib,
   wavpack,
-  wxGTK32,
+  wxwidgets_3_2,
   udev,
   jackaudioSupport ? false,
   libjack2,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftwFloat
     zlib
     wavpack
-    wxGTK32
+    wxwidgets_3_2
     yaml-cpp
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/gr/grass/package.nix b/pkgs/by-name/gr/grass/package.nix
index 97b23458ce7a..d0e064be74d4 100644
--- a/pkgs/by-name/gr/grass/package.nix
+++ b/pkgs/by-name/gr/grass/package.nix
@@ -33,7 +33,7 @@
   python3Packages,
   readline,
   sqlite,
-  wxGTK32,
+  wxwidgets_3_2,
   zlib,
   zstd,
 }:
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     proj
     readline
     sqlite
-    wxGTK32
+    wxwidgets_3_2
     zlib
     zstd
   ]
diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index 053b9c7f8f83..9d3bf5f3f330 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -30,8 +30,8 @@
   sqlite,
   vigra,
   wrapGAppsHook3,
-  wxGTK32,
-  wxGTK' ? wxGTK32,
+  wxwidgets_3_2,
+  wxGTK' ? wxwidgets_3_2,
   zlib,
 }:
 
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 11e14c5d7ed7..60218a56b109 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -12,7 +12,7 @@
   adwaita-icon-theme,
   dconf,
   gtk3,
-  wxGTK32,
+  wxwidgets_3_2,
   librsvg,
   cups,
   gsettings-desktop-schemas,
@@ -134,7 +134,7 @@ let
     else
       versionsImport.${baseName}.libVersion.version;
 
-  wxGTK = wxGTK32;
+  wxGTK = wxwidgets_3_2;
   python = python3;
   wxPython = python.pkgs.wxpython;
   addonPath = "addon.zip";
diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
index 076eb9501d88..745f08915694 100644
--- a/pkgs/by-name/le/lenmus/package.nix
+++ b/pkgs/by-name/le/lenmus/package.nix
@@ -13,7 +13,7 @@
   libpng,
   pngpp,
   zlib,
-  wxGTK32,
+  wxwidgets_3_2,
   wxsqlite3,
   fluidsynth,
   fontconfig,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     pngpp
     zlib
-    wxGTK32
+    wxwidgets_3_2
     wxsqlite3
     fluidsynth
     fontconfig
diff --git a/pkgs/by-name/me/mediainfo-gui/package.nix b/pkgs/by-name/me/mediainfo-gui/package.nix
index 878c491e45ee..a5d7caaecea4 100644
--- a/pkgs/by-name/me/mediainfo-gui/package.nix
+++ b/pkgs/by-name/me/mediainfo-gui/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   libmediainfo,
-  wxGTK32,
+  wxwidgets_3_2,
   desktop-file-utils,
   libsm,
   imagemagick,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libmediainfo
-    wxGTK32
+    wxwidgets_3_2
     desktop-file-utils
     libsm
     imagemagick
diff --git a/pkgs/by-name/me/megaglest/package.nix b/pkgs/by-name/me/megaglest/package.nix
index d4ff02faf708..27ed4c25f9f4 100644
--- a/pkgs/by-name/me/megaglest/package.nix
+++ b/pkgs/by-name/me/megaglest/package.nix
@@ -11,7 +11,7 @@
   lua,
   libvlc,
   libjpeg,
-  wxGTK32,
+  wxwidgets_3_2,
   cppunit,
   ftgl,
   glew,
@@ -57,7 +57,7 @@ let
       stdenv.cc.cc
       glew
       libGLU
-      wxGTK32
+      wxwidgets_3_2
     ];
   };
   path-env = buildEnv {
@@ -127,7 +127,7 @@ stdenv.mkDerivation {
     libpng
     libjpeg
     libvlc
-    wxGTK32
+    wxwidgets_3_2
     glib
     cppunit
     fontconfig
diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
index 4c7d3ec3fe2c..5dde256cfdb9 100644
--- a/pkgs/by-name/mm/mmex/package.nix
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -12,7 +12,7 @@
   wrapGAppsHook3,
   curl,
   sqlite,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   lua,
   wxsqlite3,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     wrapGAppsHook3
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     lsb-release
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     sqlite
-    wxGTK32
+    wxwidgets_3_2
     gtk3
     lua
     wxsqlite3
diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
index 8428293895d8..fd2da3a2cafb 100644
--- a/pkgs/by-name/mu/multivnc/package.nix
+++ b/pkgs/by-name/mu/multivnc/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   zlib,
   libjpeg,
@@ -69,7 +69,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     gtk3
-    wxGTK32
+    wxwidgets_3_2
     zlib
     libjpeg
     libvncserver-patched
diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 8811c7ce19ac..cb9669d79184 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -30,7 +30,7 @@
   portmidi,
   wayland-scanner,
   waylandpp,
-  wxGTK32,
+  wxwidgets_3_2,
   libx11,
   xorgproto,
   zstd,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsysprof-capture
     pcre2
     portmidi
-    wxGTK32
+    wxwidgets_3_2
     zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 25240b2c63a2..37268f2bb356 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -37,14 +37,14 @@
   systemd,
   onetbb,
   webkitgtk_4_1,
-  wxGTK31,
+  wxwidgets_3_1,
   libx11,
   libnoise,
   withSystemd ? stdenv.hostPlatform.isLinux,
 }:
 let
   wxGTK' =
-    (wxGTK31.override {
+    (wxwidgets_3_1.override {
       withCurl = true;
       withPrivateFonts = true;
       withWebKit = true;
diff --git a/pkgs/by-name/pc/pcem/package.nix b/pkgs/by-name/pc/pcem/package.nix
index 65e7aec32009..5d4980d1eaf5 100644
--- a/pkgs/by-name/pc/pcem/package.nix
+++ b/pkgs/by-name/pc/pcem/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchzip,
-  wxGTK32,
+  wxwidgets_3_2,
   coreutils,
   SDL2,
   openal,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     coreutils
     SDL2
     openal
diff --git a/pkgs/by-name/ph/phd2/package.nix b/pkgs/by-name/ph/phd2/package.nix
index 75d1fabb98de..0d0c3aa74fa4 100644
--- a/pkgs/by-name/ph/phd2/package.nix
+++ b/pkgs/by-name/ph/phd2/package.nix
@@ -16,7 +16,7 @@
   gtk3,
   libnova,
   libusb1,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libnova
     libusb1
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/pl/plplot/package.nix b/pkgs/by-name/pl/plplot/package.nix
index 5534fb0bc6d2..f4584b101e31 100644
--- a/pkgs/by-name/pl/plplot/package.nix
+++ b/pkgs/by-name/pl/plplot/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   enableWX ? false,
-  wxGTK32,
+  wxwidgets_3_2,
   enableXWin ? false,
   libx11,
   enablePNG ? false,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optional enableWX wxGTK32
+    lib.optional enableWX wxwidgets_3_2
     ++ lib.optional enableXWin libx11
     ++ lib.optionals enablePNG [
       cairo
diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
index 29a207cc5ba3..f7522b1e1495 100644
--- a/pkgs/by-name/po/poedit/package.nix
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -7,7 +7,7 @@
   libtool,
   gettext,
   pkg-config,
-  wxGTK32,
+  wxwidgets_3_2,
   boost,
   icu,
   lucenepp,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     lucenepp
     nlohmann_json
-    wxGTK32
+    wxwidgets_3_2
     icu
     pugixml
     gtk3
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 7b3436da5be5..ef23c31a461b 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -29,7 +29,7 @@
   openvdb,
   qhull,
   onetbb,
-  wxGTK32,
+  wxwidgets_3_2,
   libx11,
   libbgcode,
   heatshrink,
@@ -56,7 +56,7 @@ let
       hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
     };
   });
-  wxGTK-override' = if wxGTK-override == null then wxGTK32 else wxGTK-override;
+  wxGTK-override' = if wxGTK-override == null then wxwidgets_3_2 else wxGTK-override;
   opencascade-override' =
     if opencascade-override == null then opencascade-occt_7_6_1 else opencascade-override;
 in
diff --git a/pkgs/by-name/pt/pterm/package.nix b/pkgs/by-name/pt/pterm/package.nix
index 675ae8a5934a..c7f3639f6075 100644
--- a/pkgs/by-name/pt/pterm/package.nix
+++ b/pkgs/by-name/pt/pterm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libsndfile,
-  wxGTK32,
+  wxwidgets_3_2,
   SDL,
 }:
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libsndfile
     SDL
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   src = fetchurl {
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index dedc0249bba7..1550d70dc40f 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -7,7 +7,7 @@
   zip,
   gettext,
   perl,
-  wxGTK32,
+  wxwidgets_3_2,
   libxext,
   libxi,
   libxt,
@@ -41,12 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     perl
     pkg-config
-    wxGTK32
+    wxwidgets_3_2
     zip
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     curl
     qrencode
     openssl
diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index f844a04d46c3..10195ae3446e 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -18,7 +18,7 @@
   libappindicator-gtk3,
   libnotify,
   libxdg_basedir,
-  wxGTK32,
+  wxwidgets_3_2,
   # GStreamer
   glib-networking,
   gst_all_1,
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     libxdg_basedir
     lsb-release
-    wxGTK32
+    wxwidgets_3_2
     # for https gstreamer / libsoup
     glib-networking
   ]
diff --git a/pkgs/by-name/ra/rapidsvn/package.nix b/pkgs/by-name/ra/rapidsvn/package.nix
index abbaeca4ef56..99bf1dafc63e 100644
--- a/pkgs/by-name/ra/rapidsvn/package.nix
+++ b/pkgs/by-name/ra/rapidsvn/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  wxGTK32,
+  wxwidgets_3_2,
   subversion,
   apr,
   aprutil,
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     subversion
     apr
     aprutil
diff --git a/pkgs/by-name/re/rehex/package.nix b/pkgs/by-name/re/rehex/package.nix
index dbbbc6971899..1aa827713c19 100644
--- a/pkgs/by-name/re/rehex/package.nix
+++ b/pkgs/by-name/re/rehex/package.nix
@@ -10,7 +10,7 @@
   capstone,
   jansson,
   libunistring,
-  wxGTK32,
+  wxwidgets_3_2,
   lua53Packages,
   perlPackages,
   gtk3,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     capstone
     jansson
     libunistring
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ (with lua53Packages; [
     lua
diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 7d105488af7f..a95fc1b5935b 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -30,7 +30,7 @@
   proj,
   qhull,
   vigra,
-  wxGTK32,
+  wxwidgets_3_2,
   xz,
   # darwin-specific
   netcdf,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     proj
     qhull
     vigra
-    wxGTK32
+    wxwidgets_3_2
     xz
   ]
   ++ lib.optionals cudaSupport [
diff --git a/pkgs/by-name/sc/scorched3d/package.nix b/pkgs/by-name/sc/scorched3d/package.nix
index d2669a36eb24..7608ac82e937 100644
--- a/pkgs/by-name/sc/scorched3d/package.nix
+++ b/pkgs/by-name/sc/scorched3d/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   openal-soft,
   freealut,
-  wxGTK32,
+  wxwidgets_3_2,
   libogg,
   freetype,
   libvorbis,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     openal-soft
     freealut
-    wxGTK32
+    wxwidgets_3_2
     libogg
     freetype
     libvorbis
diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index 14eebfe9310e..4381f91192ce 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   which,
   zip,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   sfml_2,
   fluidsynth,
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     gtk3
     sfml_2
     fluidsynth
@@ -53,8 +53,8 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxGTK32}/lib"
-    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxGTK32) "wx-config"))
+    "-DwxWidgets_LIBRARIES=${wxwidgets_3_2}/lib"
+    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"))
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index c8ae877a1c0a..1e3d861d0f93 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   which,
   zip,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   sfml_2,
   fluidsynth,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     gtk3
     sfml_2
     fluidsynth
@@ -52,8 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxGTK32}/lib"
-    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxGTK32) "wx-config"))
+    "-DwxWidgets_LIBRARIES=${wxwidgets_3_2}/lib"
+    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"))
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
diff --git a/pkgs/by-name/so/sooperlooper/package.nix b/pkgs/by-name/so/sooperlooper/package.nix
index 0644d475067a..78b2aa4baa32 100644
--- a/pkgs/by-name/so/sooperlooper/package.nix
+++ b/pkgs/by-name/so/sooperlooper/package.nix
@@ -10,7 +10,7 @@
   libxml2,
   libjack2,
   libsndfile,
-  wxGTK32,
+  wxwidgets_3_2,
   libsigcxx,
   libsamplerate,
   rubberband,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libjack2
     libsndfile
-    wxGTK32
+    wxwidgets_3_2
     libsigcxx
     libsamplerate
     rubberband
diff --git a/pkgs/by-name/so/sound-of-sorting/package.nix b/pkgs/by-name/so/sound-of-sorting/package.nix
index 4f01b6a418cb..fcee0754c92e 100644
--- a/pkgs/by-name/so/sound-of-sorting/package.nix
+++ b/pkgs/by-name/so/sound-of-sorting/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   pkg-config,
   SDL2,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     SDL2
   ];
 
diff --git a/pkgs/by-name/sp/spatialite-gui/package.nix b/pkgs/by-name/sp/spatialite-gui/package.nix
index 42ec69fcee55..9a74ecc00beb 100644
--- a/pkgs/by-name/sp/spatialite-gui/package.nix
+++ b/pkgs/by-name/sp/spatialite-gui/package.nix
@@ -20,7 +20,7 @@
   proj,
   sqlite,
   virtualpg,
-  wxGTK32,
+  wxwidgets_3_2,
   xz,
   zstd,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     proj
     sqlite
     virtualpg
-    wxGTK32
+    wxwidgets_3_2
     xz
     zstd
   ];
diff --git a/pkgs/by-name/sp/spek/package.nix b/pkgs/by-name/sp/spek/package.nix
index 1abbb0b2a2d8..735242cd96f4 100644
--- a/pkgs/by-name/sp/spek/package.nix
+++ b/pkgs/by-name/sp/spek/package.nix
@@ -6,7 +6,7 @@
   intltool,
   pkg-config,
   ffmpeg,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   wrapGAppsHook3,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     ffmpeg
-    wxGTK32
+    wxwidgets_3_2
     gtk3
   ];
 
diff --git a/pkgs/by-name/su/super-slicer/package.nix b/pkgs/by-name/su/super-slicer/package.nix
index d5207b2cfe36..5f14f172aa4b 100644
--- a/pkgs/by-name/su/super-slicer/package.nix
+++ b/pkgs/by-name/su/super-slicer/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   fetchpatch,
   makeDesktopItem,
-  wxGTK31,
+  wxwidgets_3_1,
   prusa-slicer,
   libspnav,
   opencascade-occt_7_6,
@@ -23,7 +23,7 @@ let
     ./super-slicer-fix-cereal-1.3.1.patch
   ];
 
-  wxGTK31-prusa = wxGTK31.overrideAttrs (old: {
+  wxwidgets_3_1-prusa = wxwidgets_3_1.overrideAttrs (old: {
     pname = "wxwidgets-prusa3d-patched";
     version = "3.1.4";
     src = fetchFromGitHub {
@@ -44,7 +44,7 @@ let
       hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
       inherit patches;
       overrides = {
-        wxGTK-override = wxGTK31-prusa;
+        wxGTK-override = wxwidgets_3_1-prusa;
       };
     };
     latest = {
@@ -52,7 +52,7 @@ let
       hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
       inherit patches;
       overrides = {
-        wxGTK-override = wxGTK31-prusa;
+        wxGTK-override = wxwidgets_3_1-prusa;
       };
     };
     beta = {
diff --git a/pkgs/by-name/su/survex/package.nix b/pkgs/by-name/su/survex/package.nix
index d0bc1af7736b..88641fe1357e 100644
--- a/pkgs/by-name/su/survex/package.nix
+++ b/pkgs/by-name/su/survex/package.nix
@@ -14,7 +14,7 @@
   gdal,
   python3,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     proj
     gdal
-    wxGTK32
+    wxwidgets_3_2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # TODO: libGLU doesn't build for macOS because of Mesa issues
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   configureFlags = [
-    "WX_CONFIG=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
+    "WX_CONFIG=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index eefa424ddbdf..085c68528982 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -4,7 +4,7 @@
   fetchFromCodeberg,
   cmake,
   ninja,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   pkg-config,
   python3,
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     sratom
     suil
     twolame
-    wxGTK32
+    wxwidgets_3_2
     gtk3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/th/therion/package.nix b/pkgs/by-name/th/therion/package.nix
index 09e6cef875c6..b143aef21a8f 100644
--- a/pkgs/by-name/th/therion/package.nix
+++ b/pkgs/by-name/th/therion/package.nix
@@ -15,7 +15,7 @@
   makeWrapper,
   fmt,
   proj,
-  wxGTK32,
+  wxwidgets_3_2,
   vtk,
   freetype,
   libjpeg,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     tclPackages.tkimg
     proj
-    wxGTK32
+    wxwidgets_3_2
     vtk
     tk
     freetype
diff --git a/pkgs/by-name/tq/tqsl/package.nix b/pkgs/by-name/tq/tqsl/package.nix
index 16879752daa8..35122d3d64ba 100644
--- a/pkgs/by-name/tq/tqsl/package.nix
+++ b/pkgs/by-name/tq/tqsl/package.nix
@@ -9,7 +9,7 @@
   lmdb,
   curl,
   sqlite,
-  wxGTK32,
+  wxwidgets_3_2,
   wrapGAppsHook3,
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     lmdb
     curl
     sqlite
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   meta = {
diff --git a/pkgs/by-name/tr/treesheets/package.nix b/pkgs/by-name/tr/treesheets/package.nix
index 5aee8c97e650..06dd3e81be74 100644
--- a/pkgs/by-name/tr/treesheets/package.nix
+++ b/pkgs/by-name/tr/treesheets/package.nix
@@ -6,7 +6,7 @@
   ninja,
   wrapGAppsHook3,
   makeWrapper,
-  wxGTK32,
+  wxwidgets_3_2,
   unstableGitUpdater,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   env.NIX_CFLAGS_COMPILE = "-DPACKAGE_VERSION=\"${
diff --git a/pkgs/by-name/uc/ucblogo/package.nix b/pkgs/by-name/uc/ucblogo/package.nix
index d4cb1520e63c..53c2893ccfc9 100644
--- a/pkgs/by-name/uc/ucblogo/package.nix
+++ b/pkgs/by-name/uc/ucblogo/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  wxGTK32,
+  wxwidgets_3_2,
   texinfo,
   tetex,
   wrapGAppsHook3,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   meta = {
diff --git a/pkgs/by-name/ur/urbackup-client/package.nix b/pkgs/by-name/ur/urbackup-client/package.nix
index 50d92d94ad87..221048d48ffa 100644
--- a/pkgs/by-name/ur/urbackup-client/package.nix
+++ b/pkgs/by-name/ur/urbackup-client/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchzip,
-  wxGTK32,
+  wxwidgets_3_2,
   zlib,
   zstd,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     zlib
     zstd
   ];
diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index b069bca8eac8..5f15f39bac8d 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -11,7 +11,7 @@
   imagemagick,
   runCommand,
   libgcc,
-  wxGTK32,
+  wxwidgets_3_2,
   libGL,
   SDL2,
   openal,
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libgcc
-    wxGTK32
+    wxwidgets_3_2
     SDL2
     libGL
     openal
diff --git a/pkgs/by-name/vb/vbam/package.nix b/pkgs/by-name/vb/vbam/package.nix
index d884d63dc604..03bbc75945a7 100644
--- a/pkgs/by-name/vb/vbam/package.nix
+++ b/pkgs/by-name/vb/vbam/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   ffmpeg_7,
   gettext,
-  wxGTK32,
+  wxwidgets_3_2,
   gtk3,
   libGLU,
   libGL,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     sfml_2
     zip
     zlib
-    wxGTK32
+    wxwidgets_3_2
     gtk3
     gsettings-desktop-schemas
   ];
diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index d4d749b6645e..d55219ecf251 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -6,7 +6,7 @@
   makeself,
   yasm,
   fuse,
-  wxGTK32,
+  wxwidgets_3_2,
   lvm2,
   replaceVars,
   e2fsprogs,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fuse
     lvm2
-    wxGTK32
+    wxwidgets_3_2
     pcsclite
   ];
 
diff --git a/pkgs/by-name/wx/wxGTK31/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/wx/wxGTK31/0001-fix-assertion-using-hide-in-destroy.patch
deleted file mode 100644
index ca9eb8bf612a..000000000000
--- a/pkgs/by-name/wx/wxGTK31/0001-fix-assertion-using-hide-in-destroy.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
-Author: Tim Kosse <tim.kosse@filezilla-project.org>
-Date:   Sat Aug 26 15:37:30 2017 +0200
-
-    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
-
-diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
-index ef693690c5..8d07812031 100644
---- a/src/common/toplvcmn.cpp
-+++ b/src/common/toplvcmn.cpp
-@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
-     // any more as no events will be sent to the hidden window and without idle
-     // events we won't prune wxPendingDelete list and the application won't
-     // terminate
--    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
--                                     end = wxTopLevelWindows.end();
--          i != end;
--          ++i )
--    {
--        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
--        if ( win != this && win->IsShown() )
-+    if ( IsShown() ) {
-+        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
-+                                         end = wxTopLevelWindows.end();
-+              i != end;
-+              ++i )
-         {
--            // there remains at least one other visible TLW, we can hide this
--            // one
--            Hide();
-+            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
-+            if ( win != this && win->IsShown() )
-+            {
-+                // there remains at least one other visible TLW, we can hide this
-+                // one
-+                Hide();
- 
--            break;
-+                break;
-+            }
-         }
-     }
- 
diff --git a/pkgs/by-name/wx/wxGTK31/0002-support-webkitgtk-41.patch b/pkgs/by-name/wx/wxGTK31/0002-support-webkitgtk-41.patch
deleted file mode 100644
index 7d78c3760cf8..000000000000
--- a/pkgs/by-name/wx/wxGTK31/0002-support-webkitgtk-41.patch
+++ /dev/null
@@ -1,318 +0,0 @@
-diff --git a/build/cmake/init.cmake b/build/cmake/init.cmake
-index 3ff14ab91f..e47e9b0ceb 100644
---- a/build/cmake/init.cmake
-+++ b/build/cmake/init.cmake
-@@ -429,15 +429,21 @@ if(wxUSE_GUI)
-     if(wxUSE_WEBVIEW)
-         if(WXGTK)
-             if(wxUSE_WEBVIEW_WEBKIT)
--                find_package(LIBSOUP)
-+                set(WEBKIT_LIBSOUP_VERSION 2.4)
-                 if(WXGTK2)
-                     find_package(WEBKIT 1.0)
-                 elseif(WXGTK3)
--                    find_package(WEBKIT2)
-+                    find_package(WEBKIT2 4.1)
-+                    if(WEBKIT2_FOUND)
-+                        set(WEBKIT_LIBSOUP_VERSION 3.0)
-+                    else()
-+                        find_package(WEBKIT2 4.0)
-+                    endif()
-                     if(NOT WEBKIT2_FOUND)
-                         find_package(WEBKIT 3.0)
-                     endif()
-                 endif()
-+                find_package(LIBSOUP ${WEBKIT_LIBSOUP_VERSION})
-             endif()
-             set(wxUSE_WEBVIEW_WEBKIT OFF)
-             set(wxUSE_WEBVIEW_WEBKIT2 OFF)
-diff --git a/build/cmake/modules/FindLIBSOUP.cmake b/build/cmake/modules/FindLIBSOUP.cmake
-index cbfba1cf93..2433d141ea 100644
---- a/build/cmake/modules/FindLIBSOUP.cmake
-+++ b/build/cmake/modules/FindLIBSOUP.cmake
-@@ -31,19 +31,27 @@
- # LibSoup does not provide an easy way to retrieve its version other than its
- # .pc file, so we need to rely on PC_LIBSOUP_VERSION and REQUIRE the .pc file
- # to be found.
-+SET(LIBSOUP_VERSION 2.4)
-+if(DEFINED LIBSOUP_FIND_VERSION)
-+    SET(LIBSOUP_VERSION ${LIBSOUP_FIND_VERSION})
-+endif()
-+
-+set(LIBSOUP_INCLUDE_DIRS LIBSOUP_INCLUDE_DIRS-NOTFOUND)
-+set(LIBSOUP_LIBRARIES LIBSOUP_LIBRARIES-NOTFOUND)
-+
- FIND_PACKAGE(PkgConfig)
--PKG_CHECK_MODULES(PC_LIBSOUP QUIET libsoup-2.4)
-+PKG_CHECK_MODULES(PC_LIBSOUP QUIET libsoup-${LIBSOUP_VERSION})
- 
- if(PC_LIBSOUP_FOUND)
-     FIND_PATH(LIBSOUP_INCLUDE_DIRS
-         NAMES libsoup/soup.h
-         HINTS ${PC_LIBSOUP_INCLUDEDIR}
-         ${PC_LIBSOUP_INCLUDE_DIRS}
--        PATH_SUFFIXES libsoup-2.4
-+        PATH_SUFFIXES libsoup-${LIBSOUP_VERSION}
-         )
- 
-     FIND_LIBRARY(LIBSOUP_LIBRARIES
--        NAMES soup-2.4
-+        NAMES soup-${LIBSOUP_VERSION}
-         HINTS ${PC_LIBSOUP_LIBDIR}
-         ${PC_LIBSOUP_LIBRARY_DIRS}
-         )
-diff --git a/build/cmake/modules/FindWEBKIT2.cmake b/build/cmake/modules/FindWEBKIT2.cmake
-index 133e7a4563..e39077ac4a 100644
---- a/build/cmake/modules/FindWEBKIT2.cmake
-+++ b/build/cmake/modules/FindWEBKIT2.cmake
-@@ -5,7 +5,10 @@
- #  WEBKIT2_LIBRARIES   - List of libraries when using Webkit2.
- #  WEBKIT2_FOUND       - True if Webkit2 found.
- 
--SET( WEBKIT2_VERSION 4.0)
-+SET(WEBKIT2_VERSION 4.0)
-+if(DEFINED WEBKIT2_FIND_VERSION)
-+    SET(WEBKIT2_VERSION ${WEBKIT2_FIND_VERSION})
-+endif()
- 
- set(WEBKIT2_INCLUDE_DIR WEBKIT2_INCLUDE_DIR-NOTFOUND)
- set(WEBKIT2_LIBRARY WEBKIT2_LIBRARY-NOTFOUND)
-diff --git a/configure b/configure
-index 41e811071d..2f3ad0113e 100755
---- a/configure
-+++ b/configure
-@@ -1047,7 +1047,6 @@ infodir
- docdir
- oldincludedir
- includedir
--runstatedir
- localstatedir
- sharedstatedir
- sysconfdir
-@@ -1495,7 +1494,6 @@ datadir='${datarootdir}'
- sysconfdir='${prefix}/etc'
- sharedstatedir='${prefix}/com'
- localstatedir='${prefix}/var'
--runstatedir='${localstatedir}/run'
- includedir='${prefix}/include'
- oldincludedir='/usr/include'
- docdir='${datarootdir}/doc/${PACKAGE_TARNAME}'
-@@ -1748,15 +1746,6 @@ do
-   | -silent | --silent | --silen | --sile | --sil)
-     silent=yes ;;
- 
--  -runstatedir | --runstatedir | --runstatedi | --runstated \
--  | --runstate | --runstat | --runsta | --runst | --runs \
--  | --run | --ru | --r)
--    ac_prev=runstatedir ;;
--  -runstatedir=* | --runstatedir=* | --runstatedi=* | --runstated=* \
--  | --runstate=* | --runstat=* | --runsta=* | --runst=* | --runs=* \
--  | --run=* | --ru=* | --r=*)
--    runstatedir=$ac_optarg ;;
--
-   -sbindir | --sbindir | --sbindi | --sbind | --sbin | --sbi | --sb)
-     ac_prev=sbindir ;;
-   -sbindir=* | --sbindir=* | --sbindi=* | --sbind=* | --sbin=* \
-@@ -1894,7 +1883,7 @@ fi
- for ac_var in	exec_prefix prefix bindir sbindir libexecdir datarootdir \
- 		datadir sysconfdir sharedstatedir localstatedir includedir \
- 		oldincludedir docdir infodir htmldir dvidir pdfdir psdir \
--		libdir localedir mandir runstatedir
-+		libdir localedir mandir
- do
-   eval ac_val=\$$ac_var
-   # Remove trailing slashes.
-@@ -2047,7 +2036,6 @@ Fine tuning of the installation directories:
-   --sysconfdir=DIR        read-only single-machine data [PREFIX/etc]
-   --sharedstatedir=DIR    modifiable architecture-independent data [PREFIX/com]
-   --localstatedir=DIR     modifiable single-machine data [PREFIX/var]
--  --runstatedir=DIR       modifiable per-process data [LOCALSTATEDIR/run]
-   --libdir=DIR            object code libraries [EPREFIX/lib]
-   --includedir=DIR        C header files [PREFIX/include]
-   --oldincludedir=DIR     C header files for non-gcc [/usr/include]
-@@ -41677,6 +41665,86 @@ pkg_failed=no
- { $as_echo "$as_me:${as_lineno-$LINENO}: checking for WEBKIT" >&5
- $as_echo_n "checking for WEBKIT... " >&6; }
- 
-+if test -n "$PKG_CONFIG"; then
-+    if test -n "$WEBKIT_CFLAGS"; then
-+        pkg_cv_WEBKIT_CFLAGS="$WEBKIT_CFLAGS"
-+    else
-+        if test -n "$PKG_CONFIG" && \
-+    { { $as_echo "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"webkit2gtk-4.1\""; } >&5
-+  ($PKG_CONFIG --exists --print-errors "webkit2gtk-4.1") 2>&5
-+  ac_status=$?
-+  $as_echo "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
-+  test $ac_status = 0; }; then
-+  pkg_cv_WEBKIT_CFLAGS=`$PKG_CONFIG --cflags "webkit2gtk-4.1" 2>/dev/null`
-+else
-+  pkg_failed=yes
-+fi
-+    fi
-+else
-+	pkg_failed=untried
-+fi
-+if test -n "$PKG_CONFIG"; then
-+    if test -n "$WEBKIT_LIBS"; then
-+        pkg_cv_WEBKIT_LIBS="$WEBKIT_LIBS"
-+    else
-+        if test -n "$PKG_CONFIG" && \
-+    { { $as_echo "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"webkit2gtk-4.1\""; } >&5
-+  ($PKG_CONFIG --exists --print-errors "webkit2gtk-4.1") 2>&5
-+  ac_status=$?
-+  $as_echo "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
-+  test $ac_status = 0; }; then
-+  pkg_cv_WEBKIT_LIBS=`$PKG_CONFIG --libs "webkit2gtk-4.1" 2>/dev/null`
-+else
-+  pkg_failed=yes
-+fi
-+    fi
-+else
-+	pkg_failed=untried
-+fi
-+
-+
-+
-+if test $pkg_failed = yes; then
-+
-+if $PKG_CONFIG --atleast-pkgconfig-version 0.20; then
-+        _pkg_short_errors_supported=yes
-+else
-+        _pkg_short_errors_supported=no
-+fi
-+        if test $_pkg_short_errors_supported = yes; then
-+	        WEBKIT_PKG_ERRORS=`$PKG_CONFIG --short-errors --errors-to-stdout --print-errors "webkit2gtk-4.1"`
-+        else
-+	        WEBKIT_PKG_ERRORS=`$PKG_CONFIG --errors-to-stdout --print-errors "webkit2gtk-4.1"`
-+        fi
-+	# Put the nasty error message in config.log where it belongs
-+	echo "$WEBKIT_PKG_ERRORS" >&5
-+
-+
-+                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&5
-+$as_echo "$as_me: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&2;}
-+
-+elif test $pkg_failed = untried; then
-+
-+                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&5
-+$as_echo "$as_me: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&2;}
-+
-+else
-+	WEBKIT_CFLAGS=$pkg_cv_WEBKIT_CFLAGS
-+	WEBKIT_LIBS=$pkg_cv_WEBKIT_LIBS
-+        { $as_echo "$as_me:${as_lineno-$LINENO}: result: yes" >&5
-+$as_echo "yes" >&6; }
-+
-+                                    USE_WEBVIEW_WEBKIT2=1
-+                                    CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
-+                                    EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
-+
-+fi
-+                if test "$USE_WEBVIEW_WEBKIT2" = 0; then
-+
-+pkg_failed=no
-+{ $as_echo "$as_me:${as_lineno-$LINENO}: checking for WEBKIT" >&5
-+$as_echo_n "checking for WEBKIT... " >&6; }
-+
- if test -n "$PKG_CONFIG"; then
-     if test -n "$WEBKIT_CFLAGS"; then
-         pkg_cv_WEBKIT_CFLAGS="$WEBKIT_CFLAGS"
-@@ -41732,13 +41800,13 @@ fi
- 	echo "$WEBKIT_PKG_ERRORS" >&5
- 
- 
--                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk not found, falling back to webkitgtk" >&5
--$as_echo "$as_me: WARNING: webkit2gtk not found, falling back to webkitgtk" >&2;}
-+                                        { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&5
-+$as_echo "$as_me: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&2;}
- 
- elif test $pkg_failed = untried; then
- 
--                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk not found, falling back to webkitgtk" >&5
--$as_echo "$as_me: WARNING: webkit2gtk not found, falling back to webkitgtk" >&2;}
-+                                        { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&5
-+$as_echo "$as_me: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&2;}
- 
- else
- 	WEBKIT_CFLAGS=$pkg_cv_WEBKIT_CFLAGS
-@@ -41746,11 +41814,12 @@ else
-         { $as_echo "$as_me:${as_lineno-$LINENO}: result: yes" >&5
- $as_echo "yes" >&6; }
- 
--                                    USE_WEBVIEW_WEBKIT2=1
--                                    CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
--                                    EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
-+                                        USE_WEBVIEW_WEBKIT2=1
-+                                        CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
-+                                        EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
- 
- fi
-+                fi
-             fi
-             if test "$USE_WEBVIEW_WEBKIT2" = 0; then
-                 webkitgtk=webkit-1.0
-diff --git a/configure.in b/configure.in
-index 41c4813def..a964272d51 100644
---- a/configure.in
-+++ b/configure.in
-@@ -7474,15 +7474,27 @@ if test "$wxUSE_WEBVIEW" = "yes"; then
-         if test "$wxUSE_GTK" = 1; then
-             if test "$WXGTK3" = 1; then
-                 PKG_CHECK_MODULES([WEBKIT],
--                                  [webkit2gtk-4.0],
-+                                  [webkit2gtk-4.1],
-                                   [
-                                     USE_WEBVIEW_WEBKIT2=1
-                                     CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
-                                     EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
-                                   ],
-                                   [
--                                    AC_MSG_WARN([webkit2gtk not found, falling back to webkitgtk])
-+                                    AC_MSG_WARN([webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0])
-                                   ])
-+                if test "$USE_WEBVIEW_WEBKIT2" = 0; then
-+                    PKG_CHECK_MODULES([WEBKIT],
-+                                      [webkit2gtk-4.0],
-+                                      [
-+                                        USE_WEBVIEW_WEBKIT2=1
-+                                        CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
-+                                        EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
-+                                      ],
-+                                      [
-+                                        AC_MSG_WARN([webkit2gtk-4.0 not found, falling back to webkitgtk])
-+                                      ])
-+                fi
-             fi
-             if test "$USE_WEBVIEW_WEBKIT2" = 0; then
-                 webkitgtk=webkit-1.0
-diff --git a/src/gtk/webview_webkit2.cpp b/src/gtk/webview_webkit2.cpp
-index a0161243f9..0fb9e823ca 100644
---- a/src/gtk/webview_webkit2.cpp
-+++ b/src/gtk/webview_webkit2.cpp
-@@ -166,15 +166,18 @@ wxgtk_webview_webkit_load_failed(WebKitWebView *,
-     {
-         switch (error->code)
-         {
-+#if SOUP_MAJOR_VERSION < 3
-             case SOUP_STATUS_CANCELLED:
-                 type = wxWEBVIEW_NAV_ERR_USER_CANCELLED;
-                 break;
- 
-             case SOUP_STATUS_CANT_RESOLVE:
-+#endif
-             case SOUP_STATUS_NOT_FOUND:
-                 type = wxWEBVIEW_NAV_ERR_NOT_FOUND;
-                 break;
- 
-+#if SOUP_MAJOR_VERSION < 3
-             case SOUP_STATUS_CANT_RESOLVE_PROXY:
-             case SOUP_STATUS_CANT_CONNECT:
-             case SOUP_STATUS_CANT_CONNECT_PROXY:
-@@ -186,6 +189,7 @@ wxgtk_webview_webkit_load_failed(WebKitWebView *,
-             case SOUP_STATUS_MALFORMED:
-                 type = wxWEBVIEW_NAV_ERR_REQUEST;
-                 break;
-+#endif
- 
-             case SOUP_STATUS_BAD_REQUEST:
-                 type = wxWEBVIEW_NAV_ERR_REQUEST;
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
deleted file mode 100644
index 17b1d60e360f..000000000000
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  curl,
-  gst_all_1,
-  gtk3,
-  libGL,
-  libGLU,
-  libsm,
-  libxinerama,
-  libxtst,
-  libxxf86vm,
-  pkg-config,
-  xorgproto,
-  compat28 ? false,
-  compat30 ? true,
-  unicode ? true,
-  withCurl ? false,
-  withPrivateFonts ? false,
-  withEGL ? true,
-  withMesa ? !stdenv.hostPlatform.isDarwin,
-  withWebKit ? stdenv.hostPlatform.isDarwin,
-  webkitgtk_4_1,
-  libpng,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wxwidgets";
-  version = "3.1.7";
-
-  src = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "wxWidgets";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-9qYPatpTT28H+fz77o7/Y3YVmiK0OCsiQT5QAYe93M0=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # https://github.com/wxWidgets/wxWidgets/issues/17942
-    ./0001-fix-assertion-using-hide-in-destroy.patch
-    # Add support for libwebkit2gtk-4.1 and libsoup-3.0, cherry-picked from
-    # https://github.com/SoftFever/Orca-deps-wxWidgets/commit/1b8664426603376b68f8ca3c54de97ec630e5940
-    ./0002-support-webkitgtk-41.patch
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    gtk3
-    libsm
-    libxinerama
-    libxtst
-    libxxf86vm
-    xorgproto
-  ]
-  ++ lib.optional withCurl curl
-  ++ lib.optional withMesa libGLU
-  ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_1
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libpng
-  ];
-
-  configureFlags = [
-    "--disable-precomp-headers"
-    # This is the default option, but be explicit
-    "--disable-monolithic"
-    "--enable-mediactrl"
-    (if compat28 then "--enable-compat28" else "--disable-compat28")
-    (if compat30 then "--enable-compat30" else "--disable-compat30")
-  ]
-  ++ lib.optional (!withEGL) "--disable-glcanvasegl"
-  ++ lib.optional unicode "--enable-unicode"
-  ++ lib.optional withCurl "--enable-webrequest"
-  ++ lib.optional withPrivateFonts "--enable-privatefonts"
-  ++ lib.optional withMesa "--with-opengl"
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--with-macosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
-    "--with-osx_cocoa"
-    "--with-libiconv"
-  ]
-  ++ lib.optionals withWebKit [
-    "--enable-webview"
-    "--enable-webviewwebkit"
-  ];
-
-  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-    SEARCH_LIB = toString [
-      "${libGLU.out}/lib"
-      "${libGL.out}/lib"
-    ];
-  };
-
-  preConfigure = ''
-    substituteInPlace configure --replace \
-      'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
-    substituteInPlace configure --replace \
-      'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
-    substituteInPlace configure --replace \
-      /usr /no-such-path
-  '';
-
-  postInstall = "
-    pushd $out/include
-    ln -s wx-*/* .
-    popd
-  ";
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    inherit compat28 compat30 unicode;
-  };
-
-  meta = {
-    homepage = "https://www.wxwidgets.org/";
-    description = "Cross-Platform C++ GUI Library";
-    longDescription = ''
-      wxWidgets gives you a single, easy-to-use API for writing GUI applications
-      on multiple platforms that still utilize the native platform's controls
-      and utilities. Link with the appropriate library for your platform and
-      compiler, and your application will adopt the look and feel appropriate to
-      that platform. On top of great GUI functionality, wxWidgets gives you:
-      online help, network programming, streams, clipboard and drag and drop,
-      multithreading, image loading and saving in a variety of popular formats,
-      database support, HTML viewing and printing, and much more.
-    '';
-    license = with lib.licenses; [
-      lgpl2Plus
-      wxWindowsException31
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
deleted file mode 100644
index bc33af7fc265..000000000000
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  lib,
-  stdenv,
-  curl,
-  expat,
-  fetchFromGitHub,
-  gspell,
-  gst_all_1,
-  gtk3,
-  libGL,
-  libGLU,
-  libsm,
-  libxinerama,
-  libxtst,
-  libxxf86vm,
-  libnotify,
-  libpng,
-  libsecret,
-  libtiff,
-  libjpeg_turbo,
-  libxkbcommon,
-  zlib,
-  pcre2,
-  pkg-config,
-  xorgproto,
-  compat28 ? false,
-  compat30 ? true,
-  unicode ? true,
-  withMesa ? !stdenv.hostPlatform.isDarwin,
-  withWebKit ? true,
-  webkitgtk_4_1,
-}:
-let
-  catch = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "Catch";
-    rev = "5f5e4cecd1cafc85e109471356dec29e778d2160";
-    hash = "sha256-fB/E17tiAicAkq88Je/YFYohJ6EHJOO54oQaqiR/OzY=";
-  };
-
-  nanosvg = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "nanosvg";
-    rev = "ccdb1995134d340a93fb20e3a3d323ccb3838dd0";
-    hash = "sha256-ymziU0NgGqxPOKHwGm0QyEdK/8jL/QYk5UdIQ3Tn8jw=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wxwidgets";
-  version = "3.2.9";
-
-  src = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "wxWidgets";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-mYMUW3FnFkKHDQXb/k9UosSiWCPW7OQn+/orwq4Q95k=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    libpng
-    libtiff
-    libjpeg_turbo
-    zlib
-    pcre2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    curl
-    gspell # wxTextCtrl spell checking
-    gtk3
-    libsm
-    libxinerama
-    libxtst
-    libxxf86vm
-    libnotify # wxNotificationMessage backend
-    libsecret # wxSecretStore backend
-    libxkbcommon # proper key codes in key events
-    xorgproto
-  ]
-  ++ lib.optional withMesa libGLU
-  ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_1
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    expat
-  ];
-
-  configureFlags = [
-    "--disable-precomp-headers"
-    # This is the default option, but be explicit
-    "--disable-monolithic"
-    "--enable-mediactrl"
-    "--with-nanosvg"
-    "--disable-rpath"
-    "--enable-repro-build"
-    "--enable-webrequest"
-    (if compat28 then "--enable-compat28" else "--disable-compat28")
-    (if compat30 then "--enable-compat30" else "--disable-compat30")
-  ]
-  ++ lib.optional unicode "--enable-unicode"
-  ++ lib.optional withMesa "--with-opengl"
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--with-macosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
-    "--with-osx_cocoa"
-    "--with-libiconv"
-    "--with-urlsession" # for wxWebRequest
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "--with-libcurl" # for wxWebRequest
-  ]
-  ++ lib.optionals withWebKit [
-    "--enable-webview"
-    "--enable-webviewwebkit"
-  ];
-
-  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-    SEARCH_LIB = toString [
-      "${libGLU.out}/lib"
-      "${libGL.out}/lib"
-    ];
-  };
-
-  preConfigure = ''
-    cp -r ${catch}/* 3rdparty/catch/
-    cp -r ${nanosvg}/* 3rdparty/nanosvg/
-  '';
-
-  postInstall = "
-    pushd $out/include
-    ln -s wx-*/* .
-    popd
-  ";
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    inherit compat28 compat30 unicode;
-  };
-
-  meta = {
-    homepage = "https://www.wxwidgets.org/";
-    description = "Cross-Platform C++ GUI Library";
-    longDescription = ''
-      wxWidgets gives you a single, easy-to-use API for writing GUI applications
-      on multiple platforms that still utilize the native platform's controls
-      and utilities. Link with the appropriate library for your platform and
-      compiler, and your application will adopt the look and feel appropriate to
-      that platform. On top of great GUI functionality, wxWidgets gives you:
-      online help, network programming, streams, clipboard and drag and drop,
-      multithreading, image loading and saving in a variety of popular formats,
-      database support, HTML viewing and printing, and much more.
-    '';
-    license = with lib.licenses; [
-      lgpl2Plus
-      wxWindowsException31
-    ];
-    maintainers = with lib.maintainers; [
-      fliegendewurst
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/wx/wxc/package.nix b/pkgs/by-name/wx/wxc/package.nix
index 9628cc8ed501..a92535a62926 100644
--- a/pkgs/by-name/wx/wxc/package.nix
+++ b/pkgs/by-name/wx/wxc/package.nix
@@ -4,7 +4,7 @@
   fetchFromCodeberg,
   cmake,
   libGL,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    wxGTK32 # in nativeBuildInputs because of wx-config
+    wxwidgets_3_2 # in nativeBuildInputs because of wx-config
   ];
 
   buildInputs = [
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
       wxWindowsException31
     ];
     maintainers = with lib.maintainers; [ fgaz ];
-    platforms = wxGTK32.meta.platforms;
+    platforms = wxwidgets_3_2.meta.platforms;
   };
 })
diff --git a/pkgs/by-name/wx/wxformbuilder/package.nix b/pkgs/by-name/wx/wxformbuilder/package.nix
index 3bda111dc931..bb23475919f7 100644
--- a/pkgs/by-name/wx/wxformbuilder/package.nix
+++ b/pkgs/by-name/wx/wxformbuilder/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
   shared-mime-info,
   boost,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/wx/wxhexeditor/package.nix b/pkgs/by-name/wx/wxhexeditor/package.nix
index 66d705ab90f1..a8ae91e8debc 100644
--- a/pkgs/by-name/wx/wxhexeditor/package.nix
+++ b/pkgs/by-name/wx/wxhexeditor/package.nix
@@ -8,7 +8,7 @@
   gettext,
   libtool,
   python3,
-  wxGTK32,
+  wxwidgets_3_2,
   wrapGAppsHook3,
   llvmPackages,
 }:
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     libtool
     python3
-    wxGTK32
+    wxwidgets_3_2
     wrapGAppsHook3
   ];
 
diff --git a/pkgs/by-name/wx/wxmacmolplt/package.nix b/pkgs/by-name/wx/wxmacmolplt/package.nix
index 4629193946c9..bbd76bd3b89f 100644
--- a/pkgs/by-name/wx/wxmacmolplt/package.nix
+++ b/pkgs/by-name/wx/wxmacmolplt/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  wxGTK32,
+  wxwidgets_3_2,
   libGL,
   libGLU,
   pkg-config,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
   ];
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     libGL
     libGLU
     libx11
diff --git a/pkgs/by-name/wx/wxsqlite3/package.nix b/pkgs/by-name/wx/wxsqlite3/package.nix
index 18da48b8af14..da7760010b34 100644
--- a/pkgs/by-name/wx/wxsqlite3/package.nix
+++ b/pkgs/by-name/wx/wxsqlite3/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  wxGTK32,
+  wxwidgets_3_2,
   sqlite,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     sqlite
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/wx/wxsqliteplus/package.nix b/pkgs/by-name/wx/wxsqliteplus/package.nix
index 9fcd3ab13e72..4f7dad29104d 100644
--- a/pkgs/by-name/wx/wxsqliteplus/package.nix
+++ b/pkgs/by-name/wx/wxsqliteplus/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   makeWrapper,
-  wxGTK32,
+  wxwidgets_3_2,
   wxsqlite3,
   sqlite,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     wxsqlite3
     sqlite
   ];
diff --git a/pkgs/by-name/wx/wxsvg/package.nix b/pkgs/by-name/wx/wxsvg/package.nix
index 7897c22e7935..848622de65ba 100644
--- a/pkgs/by-name/wx/wxsvg/package.nix
+++ b/pkgs/by-name/wx/wxsvg/package.nix
@@ -8,7 +8,7 @@
   libexif,
   pango,
   pkg-config,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     libexif
     pango
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   enableParallelBuilding = true;
@@ -51,6 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
-    inherit (wxGTK32.meta) platforms;
+    inherit (wxwidgets_3_2.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/wx/wxwidgets_3_1/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/wx/wxwidgets_3_1/0001-fix-assertion-using-hide-in-destroy.patch
new file mode 100644
index 000000000000..ca9eb8bf612a
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets_3_1/0001-fix-assertion-using-hide-in-destroy.patch
@@ -0,0 +1,43 @@
+commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
+Author: Tim Kosse <tim.kosse@filezilla-project.org>
+Date:   Sat Aug 26 15:37:30 2017 +0200
+
+    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
+
+diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
+index ef693690c5..8d07812031 100644
+--- a/src/common/toplvcmn.cpp
++++ b/src/common/toplvcmn.cpp
+@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
+     // any more as no events will be sent to the hidden window and without idle
+     // events we won't prune wxPendingDelete list and the application won't
+     // terminate
+-    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
+-                                     end = wxTopLevelWindows.end();
+-          i != end;
+-          ++i )
+-    {
+-        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
+-        if ( win != this && win->IsShown() )
++    if ( IsShown() ) {
++        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
++                                         end = wxTopLevelWindows.end();
++              i != end;
++              ++i )
+         {
+-            // there remains at least one other visible TLW, we can hide this
+-            // one
+-            Hide();
++            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
++            if ( win != this && win->IsShown() )
++            {
++                // there remains at least one other visible TLW, we can hide this
++                // one
++                Hide();
+ 
+-            break;
++                break;
++            }
+         }
+     }
+ 
diff --git a/pkgs/by-name/wx/wxwidgets_3_1/0002-support-webkitgtk-41.patch b/pkgs/by-name/wx/wxwidgets_3_1/0002-support-webkitgtk-41.patch
new file mode 100644
index 000000000000..7d78c3760cf8
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets_3_1/0002-support-webkitgtk-41.patch
@@ -0,0 +1,318 @@
+diff --git a/build/cmake/init.cmake b/build/cmake/init.cmake
+index 3ff14ab91f..e47e9b0ceb 100644
+--- a/build/cmake/init.cmake
++++ b/build/cmake/init.cmake
+@@ -429,15 +429,21 @@ if(wxUSE_GUI)
+     if(wxUSE_WEBVIEW)
+         if(WXGTK)
+             if(wxUSE_WEBVIEW_WEBKIT)
+-                find_package(LIBSOUP)
++                set(WEBKIT_LIBSOUP_VERSION 2.4)
+                 if(WXGTK2)
+                     find_package(WEBKIT 1.0)
+                 elseif(WXGTK3)
+-                    find_package(WEBKIT2)
++                    find_package(WEBKIT2 4.1)
++                    if(WEBKIT2_FOUND)
++                        set(WEBKIT_LIBSOUP_VERSION 3.0)
++                    else()
++                        find_package(WEBKIT2 4.0)
++                    endif()
+                     if(NOT WEBKIT2_FOUND)
+                         find_package(WEBKIT 3.0)
+                     endif()
+                 endif()
++                find_package(LIBSOUP ${WEBKIT_LIBSOUP_VERSION})
+             endif()
+             set(wxUSE_WEBVIEW_WEBKIT OFF)
+             set(wxUSE_WEBVIEW_WEBKIT2 OFF)
+diff --git a/build/cmake/modules/FindLIBSOUP.cmake b/build/cmake/modules/FindLIBSOUP.cmake
+index cbfba1cf93..2433d141ea 100644
+--- a/build/cmake/modules/FindLIBSOUP.cmake
++++ b/build/cmake/modules/FindLIBSOUP.cmake
+@@ -31,19 +31,27 @@
+ # LibSoup does not provide an easy way to retrieve its version other than its
+ # .pc file, so we need to rely on PC_LIBSOUP_VERSION and REQUIRE the .pc file
+ # to be found.
++SET(LIBSOUP_VERSION 2.4)
++if(DEFINED LIBSOUP_FIND_VERSION)
++    SET(LIBSOUP_VERSION ${LIBSOUP_FIND_VERSION})
++endif()
++
++set(LIBSOUP_INCLUDE_DIRS LIBSOUP_INCLUDE_DIRS-NOTFOUND)
++set(LIBSOUP_LIBRARIES LIBSOUP_LIBRARIES-NOTFOUND)
++
+ FIND_PACKAGE(PkgConfig)
+-PKG_CHECK_MODULES(PC_LIBSOUP QUIET libsoup-2.4)
++PKG_CHECK_MODULES(PC_LIBSOUP QUIET libsoup-${LIBSOUP_VERSION})
+ 
+ if(PC_LIBSOUP_FOUND)
+     FIND_PATH(LIBSOUP_INCLUDE_DIRS
+         NAMES libsoup/soup.h
+         HINTS ${PC_LIBSOUP_INCLUDEDIR}
+         ${PC_LIBSOUP_INCLUDE_DIRS}
+-        PATH_SUFFIXES libsoup-2.4
++        PATH_SUFFIXES libsoup-${LIBSOUP_VERSION}
+         )
+ 
+     FIND_LIBRARY(LIBSOUP_LIBRARIES
+-        NAMES soup-2.4
++        NAMES soup-${LIBSOUP_VERSION}
+         HINTS ${PC_LIBSOUP_LIBDIR}
+         ${PC_LIBSOUP_LIBRARY_DIRS}
+         )
+diff --git a/build/cmake/modules/FindWEBKIT2.cmake b/build/cmake/modules/FindWEBKIT2.cmake
+index 133e7a4563..e39077ac4a 100644
+--- a/build/cmake/modules/FindWEBKIT2.cmake
++++ b/build/cmake/modules/FindWEBKIT2.cmake
+@@ -5,7 +5,10 @@
+ #  WEBKIT2_LIBRARIES   - List of libraries when using Webkit2.
+ #  WEBKIT2_FOUND       - True if Webkit2 found.
+ 
+-SET( WEBKIT2_VERSION 4.0)
++SET(WEBKIT2_VERSION 4.0)
++if(DEFINED WEBKIT2_FIND_VERSION)
++    SET(WEBKIT2_VERSION ${WEBKIT2_FIND_VERSION})
++endif()
+ 
+ set(WEBKIT2_INCLUDE_DIR WEBKIT2_INCLUDE_DIR-NOTFOUND)
+ set(WEBKIT2_LIBRARY WEBKIT2_LIBRARY-NOTFOUND)
+diff --git a/configure b/configure
+index 41e811071d..2f3ad0113e 100755
+--- a/configure
++++ b/configure
+@@ -1047,7 +1047,6 @@ infodir
+ docdir
+ oldincludedir
+ includedir
+-runstatedir
+ localstatedir
+ sharedstatedir
+ sysconfdir
+@@ -1495,7 +1494,6 @@ datadir='${datarootdir}'
+ sysconfdir='${prefix}/etc'
+ sharedstatedir='${prefix}/com'
+ localstatedir='${prefix}/var'
+-runstatedir='${localstatedir}/run'
+ includedir='${prefix}/include'
+ oldincludedir='/usr/include'
+ docdir='${datarootdir}/doc/${PACKAGE_TARNAME}'
+@@ -1748,15 +1746,6 @@ do
+   | -silent | --silent | --silen | --sile | --sil)
+     silent=yes ;;
+ 
+-  -runstatedir | --runstatedir | --runstatedi | --runstated \
+-  | --runstate | --runstat | --runsta | --runst | --runs \
+-  | --run | --ru | --r)
+-    ac_prev=runstatedir ;;
+-  -runstatedir=* | --runstatedir=* | --runstatedi=* | --runstated=* \
+-  | --runstate=* | --runstat=* | --runsta=* | --runst=* | --runs=* \
+-  | --run=* | --ru=* | --r=*)
+-    runstatedir=$ac_optarg ;;
+-
+   -sbindir | --sbindir | --sbindi | --sbind | --sbin | --sbi | --sb)
+     ac_prev=sbindir ;;
+   -sbindir=* | --sbindir=* | --sbindi=* | --sbind=* | --sbin=* \
+@@ -1894,7 +1883,7 @@ fi
+ for ac_var in	exec_prefix prefix bindir sbindir libexecdir datarootdir \
+ 		datadir sysconfdir sharedstatedir localstatedir includedir \
+ 		oldincludedir docdir infodir htmldir dvidir pdfdir psdir \
+-		libdir localedir mandir runstatedir
++		libdir localedir mandir
+ do
+   eval ac_val=\$$ac_var
+   # Remove trailing slashes.
+@@ -2047,7 +2036,6 @@ Fine tuning of the installation directories:
+   --sysconfdir=DIR        read-only single-machine data [PREFIX/etc]
+   --sharedstatedir=DIR    modifiable architecture-independent data [PREFIX/com]
+   --localstatedir=DIR     modifiable single-machine data [PREFIX/var]
+-  --runstatedir=DIR       modifiable per-process data [LOCALSTATEDIR/run]
+   --libdir=DIR            object code libraries [EPREFIX/lib]
+   --includedir=DIR        C header files [PREFIX/include]
+   --oldincludedir=DIR     C header files for non-gcc [/usr/include]
+@@ -41677,6 +41665,86 @@ pkg_failed=no
+ { $as_echo "$as_me:${as_lineno-$LINENO}: checking for WEBKIT" >&5
+ $as_echo_n "checking for WEBKIT... " >&6; }
+ 
++if test -n "$PKG_CONFIG"; then
++    if test -n "$WEBKIT_CFLAGS"; then
++        pkg_cv_WEBKIT_CFLAGS="$WEBKIT_CFLAGS"
++    else
++        if test -n "$PKG_CONFIG" && \
++    { { $as_echo "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"webkit2gtk-4.1\""; } >&5
++  ($PKG_CONFIG --exists --print-errors "webkit2gtk-4.1") 2>&5
++  ac_status=$?
++  $as_echo "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
++  test $ac_status = 0; }; then
++  pkg_cv_WEBKIT_CFLAGS=`$PKG_CONFIG --cflags "webkit2gtk-4.1" 2>/dev/null`
++else
++  pkg_failed=yes
++fi
++    fi
++else
++	pkg_failed=untried
++fi
++if test -n "$PKG_CONFIG"; then
++    if test -n "$WEBKIT_LIBS"; then
++        pkg_cv_WEBKIT_LIBS="$WEBKIT_LIBS"
++    else
++        if test -n "$PKG_CONFIG" && \
++    { { $as_echo "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"webkit2gtk-4.1\""; } >&5
++  ($PKG_CONFIG --exists --print-errors "webkit2gtk-4.1") 2>&5
++  ac_status=$?
++  $as_echo "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
++  test $ac_status = 0; }; then
++  pkg_cv_WEBKIT_LIBS=`$PKG_CONFIG --libs "webkit2gtk-4.1" 2>/dev/null`
++else
++  pkg_failed=yes
++fi
++    fi
++else
++	pkg_failed=untried
++fi
++
++
++
++if test $pkg_failed = yes; then
++
++if $PKG_CONFIG --atleast-pkgconfig-version 0.20; then
++        _pkg_short_errors_supported=yes
++else
++        _pkg_short_errors_supported=no
++fi
++        if test $_pkg_short_errors_supported = yes; then
++	        WEBKIT_PKG_ERRORS=`$PKG_CONFIG --short-errors --errors-to-stdout --print-errors "webkit2gtk-4.1"`
++        else
++	        WEBKIT_PKG_ERRORS=`$PKG_CONFIG --errors-to-stdout --print-errors "webkit2gtk-4.1"`
++        fi
++	# Put the nasty error message in config.log where it belongs
++	echo "$WEBKIT_PKG_ERRORS" >&5
++
++
++                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&5
++$as_echo "$as_me: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&2;}
++
++elif test $pkg_failed = untried; then
++
++                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&5
++$as_echo "$as_me: WARNING: webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0" >&2;}
++
++else
++	WEBKIT_CFLAGS=$pkg_cv_WEBKIT_CFLAGS
++	WEBKIT_LIBS=$pkg_cv_WEBKIT_LIBS
++        { $as_echo "$as_me:${as_lineno-$LINENO}: result: yes" >&5
++$as_echo "yes" >&6; }
++
++                                    USE_WEBVIEW_WEBKIT2=1
++                                    CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
++                                    EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
++
++fi
++                if test "$USE_WEBVIEW_WEBKIT2" = 0; then
++
++pkg_failed=no
++{ $as_echo "$as_me:${as_lineno-$LINENO}: checking for WEBKIT" >&5
++$as_echo_n "checking for WEBKIT... " >&6; }
++
+ if test -n "$PKG_CONFIG"; then
+     if test -n "$WEBKIT_CFLAGS"; then
+         pkg_cv_WEBKIT_CFLAGS="$WEBKIT_CFLAGS"
+@@ -41732,13 +41800,13 @@ fi
+ 	echo "$WEBKIT_PKG_ERRORS" >&5
+ 
+ 
+-                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk not found, falling back to webkitgtk" >&5
+-$as_echo "$as_me: WARNING: webkit2gtk not found, falling back to webkitgtk" >&2;}
++                                        { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&5
++$as_echo "$as_me: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&2;}
+ 
+ elif test $pkg_failed = untried; then
+ 
+-                                    { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk not found, falling back to webkitgtk" >&5
+-$as_echo "$as_me: WARNING: webkit2gtk not found, falling back to webkitgtk" >&2;}
++                                        { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&5
++$as_echo "$as_me: WARNING: webkit2gtk-4.0 not found, falling back to webkitgtk" >&2;}
+ 
+ else
+ 	WEBKIT_CFLAGS=$pkg_cv_WEBKIT_CFLAGS
+@@ -41746,11 +41814,12 @@ else
+         { $as_echo "$as_me:${as_lineno-$LINENO}: result: yes" >&5
+ $as_echo "yes" >&6; }
+ 
+-                                    USE_WEBVIEW_WEBKIT2=1
+-                                    CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
+-                                    EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
++                                        USE_WEBVIEW_WEBKIT2=1
++                                        CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
++                                        EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
+ 
+ fi
++                fi
+             fi
+             if test "$USE_WEBVIEW_WEBKIT2" = 0; then
+                 webkitgtk=webkit-1.0
+diff --git a/configure.in b/configure.in
+index 41c4813def..a964272d51 100644
+--- a/configure.in
++++ b/configure.in
+@@ -7474,15 +7474,27 @@ if test "$wxUSE_WEBVIEW" = "yes"; then
+         if test "$wxUSE_GTK" = 1; then
+             if test "$WXGTK3" = 1; then
+                 PKG_CHECK_MODULES([WEBKIT],
+-                                  [webkit2gtk-4.0],
++                                  [webkit2gtk-4.1],
+                                   [
+                                     USE_WEBVIEW_WEBKIT2=1
+                                     CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
+                                     EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
+                                   ],
+                                   [
+-                                    AC_MSG_WARN([webkit2gtk not found, falling back to webkitgtk])
++                                    AC_MSG_WARN([webkit2gtk-4.1 not found, falling back to webkit2gtk-4.0])
+                                   ])
++                if test "$USE_WEBVIEW_WEBKIT2" = 0; then
++                    PKG_CHECK_MODULES([WEBKIT],
++                                      [webkit2gtk-4.0],
++                                      [
++                                        USE_WEBVIEW_WEBKIT2=1
++                                        CXXFLAGS="$CXXFLAGS $WEBKIT_CFLAGS"
++                                        EXTRALIBS_WEBVIEW="$WEBKIT_LIBS"
++                                      ],
++                                      [
++                                        AC_MSG_WARN([webkit2gtk-4.0 not found, falling back to webkitgtk])
++                                      ])
++                fi
+             fi
+             if test "$USE_WEBVIEW_WEBKIT2" = 0; then
+                 webkitgtk=webkit-1.0
+diff --git a/src/gtk/webview_webkit2.cpp b/src/gtk/webview_webkit2.cpp
+index a0161243f9..0fb9e823ca 100644
+--- a/src/gtk/webview_webkit2.cpp
++++ b/src/gtk/webview_webkit2.cpp
+@@ -166,15 +166,18 @@ wxgtk_webview_webkit_load_failed(WebKitWebView *,
+     {
+         switch (error->code)
+         {
++#if SOUP_MAJOR_VERSION < 3
+             case SOUP_STATUS_CANCELLED:
+                 type = wxWEBVIEW_NAV_ERR_USER_CANCELLED;
+                 break;
+ 
+             case SOUP_STATUS_CANT_RESOLVE:
++#endif
+             case SOUP_STATUS_NOT_FOUND:
+                 type = wxWEBVIEW_NAV_ERR_NOT_FOUND;
+                 break;
+ 
++#if SOUP_MAJOR_VERSION < 3
+             case SOUP_STATUS_CANT_RESOLVE_PROXY:
+             case SOUP_STATUS_CANT_CONNECT:
+             case SOUP_STATUS_CANT_CONNECT_PROXY:
+@@ -186,6 +189,7 @@ wxgtk_webview_webkit_load_failed(WebKitWebView *,
+             case SOUP_STATUS_MALFORMED:
+                 type = wxWEBVIEW_NAV_ERR_REQUEST;
+                 break;
++#endif
+ 
+             case SOUP_STATUS_BAD_REQUEST:
+                 type = wxWEBVIEW_NAV_ERR_REQUEST;
diff --git a/pkgs/by-name/wx/wxwidgets_3_1/package.nix b/pkgs/by-name/wx/wxwidgets_3_1/package.nix
new file mode 100644
index 000000000000..17b1d60e360f
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets_3_1/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  curl,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libsm,
+  libxinerama,
+  libxtst,
+  libxxf86vm,
+  pkg-config,
+  xorgproto,
+  compat28 ? false,
+  compat30 ? true,
+  unicode ? true,
+  withCurl ? false,
+  withPrivateFonts ? false,
+  withEGL ? true,
+  withMesa ? !stdenv.hostPlatform.isDarwin,
+  withWebKit ? stdenv.hostPlatform.isDarwin,
+  webkitgtk_4_1,
+  libpng,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxwidgets";
+  version = "3.1.7";
+
+  src = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9qYPatpTT28H+fz77o7/Y3YVmiK0OCsiQT5QAYe93M0=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # https://github.com/wxWidgets/wxWidgets/issues/17942
+    ./0001-fix-assertion-using-hide-in-destroy.patch
+    # Add support for libwebkit2gtk-4.1 and libsoup-3.0, cherry-picked from
+    # https://github.com/SoftFever/Orca-deps-wxWidgets/commit/1b8664426603376b68f8ca3c54de97ec630e5940
+    ./0002-support-webkitgtk-41.patch
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    gtk3
+    libsm
+    libxinerama
+    libxtst
+    libxxf86vm
+    xorgproto
+  ]
+  ++ lib.optional withCurl curl
+  ++ lib.optional withMesa libGLU
+  ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_1
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libpng
+  ];
+
+  configureFlags = [
+    "--disable-precomp-headers"
+    # This is the default option, but be explicit
+    "--disable-monolithic"
+    "--enable-mediactrl"
+    (if compat28 then "--enable-compat28" else "--disable-compat28")
+    (if compat30 then "--enable-compat30" else "--disable-compat30")
+  ]
+  ++ lib.optional (!withEGL) "--disable-glcanvasegl"
+  ++ lib.optional unicode "--enable-unicode"
+  ++ lib.optional withCurl "--enable-webrequest"
+  ++ lib.optional withPrivateFonts "--enable-privatefonts"
+  ++ lib.optional withMesa "--with-opengl"
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--with-macosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
+    "--with-osx_cocoa"
+    "--with-libiconv"
+  ]
+  ++ lib.optionals withWebKit [
+    "--enable-webview"
+    "--enable-webviewwebkit"
+  ];
+
+  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+    SEARCH_LIB = toString [
+      "${libGLU.out}/lib"
+      "${libGL.out}/lib"
+    ];
+  };
+
+  preConfigure = ''
+    substituteInPlace configure --replace \
+      'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
+    substituteInPlace configure --replace \
+      'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
+    substituteInPlace configure --replace \
+      /usr /no-such-path
+  '';
+
+  postInstall = "
+    pushd $out/include
+    ln -s wx-*/* .
+    popd
+  ";
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit compat28 compat30 unicode;
+  };
+
+  meta = {
+    homepage = "https://www.wxwidgets.org/";
+    description = "Cross-Platform C++ GUI Library";
+    longDescription = ''
+      wxWidgets gives you a single, easy-to-use API for writing GUI applications
+      on multiple platforms that still utilize the native platform's controls
+      and utilities. Link with the appropriate library for your platform and
+      compiler, and your application will adopt the look and feel appropriate to
+      that platform. On top of great GUI functionality, wxWidgets gives you:
+      online help, network programming, streams, clipboard and drag and drop,
+      multithreading, image loading and saving in a variety of popular formats,
+      database support, HTML viewing and printing, and much more.
+    '';
+    license = with lib.licenses; [
+      lgpl2Plus
+      wxWindowsException31
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/wx/wxwidgets_3_2/package.nix b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
new file mode 100644
index 000000000000..bc33af7fc265
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
@@ -0,0 +1,163 @@
+{
+  lib,
+  stdenv,
+  curl,
+  expat,
+  fetchFromGitHub,
+  gspell,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libsm,
+  libxinerama,
+  libxtst,
+  libxxf86vm,
+  libnotify,
+  libpng,
+  libsecret,
+  libtiff,
+  libjpeg_turbo,
+  libxkbcommon,
+  zlib,
+  pcre2,
+  pkg-config,
+  xorgproto,
+  compat28 ? false,
+  compat30 ? true,
+  unicode ? true,
+  withMesa ? !stdenv.hostPlatform.isDarwin,
+  withWebKit ? true,
+  webkitgtk_4_1,
+}:
+let
+  catch = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "Catch";
+    rev = "5f5e4cecd1cafc85e109471356dec29e778d2160";
+    hash = "sha256-fB/E17tiAicAkq88Je/YFYohJ6EHJOO54oQaqiR/OzY=";
+  };
+
+  nanosvg = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "nanosvg";
+    rev = "ccdb1995134d340a93fb20e3a3d323ccb3838dd0";
+    hash = "sha256-ymziU0NgGqxPOKHwGm0QyEdK/8jL/QYk5UdIQ3Tn8jw=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxwidgets";
+  version = "3.2.9";
+
+  src = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mYMUW3FnFkKHDQXb/k9UosSiWCPW7OQn+/orwq4Q95k=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    libpng
+    libtiff
+    libjpeg_turbo
+    zlib
+    pcre2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    curl
+    gspell # wxTextCtrl spell checking
+    gtk3
+    libsm
+    libxinerama
+    libxtst
+    libxxf86vm
+    libnotify # wxNotificationMessage backend
+    libsecret # wxSecretStore backend
+    libxkbcommon # proper key codes in key events
+    xorgproto
+  ]
+  ++ lib.optional withMesa libGLU
+  ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_1
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    expat
+  ];
+
+  configureFlags = [
+    "--disable-precomp-headers"
+    # This is the default option, but be explicit
+    "--disable-monolithic"
+    "--enable-mediactrl"
+    "--with-nanosvg"
+    "--disable-rpath"
+    "--enable-repro-build"
+    "--enable-webrequest"
+    (if compat28 then "--enable-compat28" else "--disable-compat28")
+    (if compat30 then "--enable-compat30" else "--disable-compat30")
+  ]
+  ++ lib.optional unicode "--enable-unicode"
+  ++ lib.optional withMesa "--with-opengl"
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--with-macosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
+    "--with-osx_cocoa"
+    "--with-libiconv"
+    "--with-urlsession" # for wxWebRequest
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "--with-libcurl" # for wxWebRequest
+  ]
+  ++ lib.optionals withWebKit [
+    "--enable-webview"
+    "--enable-webviewwebkit"
+  ];
+
+  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+    SEARCH_LIB = toString [
+      "${libGLU.out}/lib"
+      "${libGL.out}/lib"
+    ];
+  };
+
+  preConfigure = ''
+    cp -r ${catch}/* 3rdparty/catch/
+    cp -r ${nanosvg}/* 3rdparty/nanosvg/
+  '';
+
+  postInstall = "
+    pushd $out/include
+    ln -s wx-*/* .
+    popd
+  ";
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit compat28 compat30 unicode;
+  };
+
+  meta = {
+    homepage = "https://www.wxwidgets.org/";
+    description = "Cross-Platform C++ GUI Library";
+    longDescription = ''
+      wxWidgets gives you a single, easy-to-use API for writing GUI applications
+      on multiple platforms that still utilize the native platform's controls
+      and utilities. Link with the appropriate library for your platform and
+      compiler, and your application will adopt the look and feel appropriate to
+      that platform. On top of great GUI functionality, wxWidgets gives you:
+      online help, network programming, streams, clipboard and drag and drop,
+      multithreading, image loading and saving in a variety of popular formats,
+      database support, HTML viewing and printing, and much more.
+    '';
+    license = with lib.licenses; [
+      lgpl2Plus
+      wxWindowsException31
+    ];
+    maintainers = with lib.maintainers; [
+      fliegendewurst
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/xc/xchm/package.nix b/pkgs/by-name/xc/xchm/package.nix
index 679c8785d59b..449e266a34ff 100644
--- a/pkgs/by-name/xc/xchm/package.nix
+++ b/pkgs/by-name/xc/xchm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  wxGTK32,
+  wxwidgets_3_2,
   chmlib,
   desktopToDarwinBundle,
 }:
@@ -27,14 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     chmlib
   ];
 
-  configureFlags = [ "--with-wx-prefix=${wxGTK32}" ];
+  configureFlags = [ "--with-wx-prefix=${wxwidgets_3_2}" ];
 
   preConfigure = ''
-    export LDFLAGS="$LDFLAGS $(${wxGTK32}/bin/wx-config --libs std,aui | sed -e s@-pthread@@)"
+    export LDFLAGS="$LDFLAGS $(${wxwidgets_3_2}/bin/wx-config --libs std,aui | sed -e s@-pthread@@)"
   '';
 
   meta = {
diff --git a/pkgs/by-name/xm/xmlcopyeditor/package.nix b/pkgs/by-name/xm/xmlcopyeditor/package.nix
index 156b444867e7..5542d144efa2 100644
--- a/pkgs/by-name/xm/xmlcopyeditor/package.nix
+++ b/pkgs/by-name/xm/xmlcopyeditor/package.nix
@@ -10,7 +10,7 @@
   libxml2,
   libxslt,
   pcre2,
-  wxGTK32,
+  wxwidgets_3_2,
   xercesc,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt
     pcre2
-    wxGTK32
+    wxwidgets_3_2
     xercesc
   ];
 
diff --git a/pkgs/by-name/xy/xylib/package.nix b/pkgs/by-name/xy/xylib/package.nix
index 563dfff3b320..b62ae98ea8e9 100644
--- a/pkgs/by-name/xy/xylib/package.nix
+++ b/pkgs/by-name/xy/xylib/package.nix
@@ -5,7 +5,7 @@
   boost,
   zlib,
   bzip2,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,11 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     zlib
     bzip2
-    wxGTK32
+    wxwidgets_3_2
   ];
 
   configureFlags = [
-    "--with-wx-config=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
+    "--with-wx-config=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
   ];
 
   meta = {
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index 6e4a62bbbb37..f0b49dd9b49d 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -34,7 +34,7 @@
   cxxtest,
   freetype,
   withEditor ? true,
-  wxGTK32,
+  wxwidgets_3_2,
 }:
 
 # You can find more instructions on how to build 0ad here:
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     premake5
     cxxtest
   ]
-  ++ lib.optional withEditor wxGTK32;
+  ++ lib.optional withEditor wxwidgets_3_2;
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-I${xorgproto}/include"
diff --git a/pkgs/by-name/zo/zod/package.nix b/pkgs/by-name/zo/zod/package.nix
index 2626a6d18a34..161bf682b19e 100644
--- a/pkgs/by-name/zo/zod/package.nix
+++ b/pkgs/by-name/zo/zod/package.nix
@@ -8,7 +8,7 @@
   SDL_ttf,
   SDL_mixer,
   libmysqlclient,
-  wxGTK32,
+  wxwidgets_3_2,
   symlinkJoin,
   runCommandLocal,
   makeWrapper,
@@ -35,7 +35,7 @@ let
     SDL_ttf
     SDL_mixer
     libmysqlclient
-    wxGTK32
+    wxwidgets_3_2
     coreutils
   ];
   hardeningDisable = [ "format" ];
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2e0aee58aa7b..ad945875cfb8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -628,8 +628,8 @@ builtins.intersectAttrs super {
 
   # wxc supports wxGTX >= 3.0, but our current default version points to 2.8.
   # http://hydra.cryp.to/build/1331287/log/raw
-  wxc = (addBuildDepend self.split super.wxc).override { wxGTK = pkgs.wxGTK32; };
-  wxcore = super.wxcore.override { wxGTK = pkgs.wxGTK32; };
+  wxc = (addBuildDepend self.split super.wxc).override { wxGTK = pkgs.wxwidgets_3_2; };
+  wxcore = super.wxcore.override { wxGTK = pkgs.wxwidgets_3_2; };
 
   shellify = enableSeparateBinOutput super.shellify;
   specup = enableSeparateBinOutput super.specup;
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 5d6b0f3eb699..de761f5be030 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -40,7 +40,7 @@
   systemd,
   unixODBC,
   wrapGAppsHook3,
-  wxGTK32,
+  wxwidgets_3_2,
   libx11,
   zlib,
 }:
@@ -53,12 +53,12 @@ let
 
   wxPackages2 =
     if stdenv.hostPlatform.isDarwin then
-      [ wxGTK32 ]
+      [ wxwidgets_3_2 ]
     else
       [
         libGL
         libGLU
-        wxGTK32
+        wxwidgets_3_2
         libx11
         wrapGAppsHook3
       ];
diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
index ce3d127517ae..2b0d720c7df7 100644
--- a/pkgs/development/interpreters/gnudatalanguage/default.nix
+++ b/pkgs/development/interpreters/gnudatalanguage/default.nix
@@ -60,7 +60,7 @@
   # wxWidgets is preferred over X11 for this project but we only have it on Linux
   # and Darwin.
   enableWX ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
-  wxGTK32,
+  wxwidgets_3_2,
   # X11: OFF by default for platform consistency. Use X where WX is not available
   enableXWin ? (!stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin),
 }:
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enableXWin plplot-with-drivers.libx11
   ++ lib.optional enableGRIB eccodes
   ++ lib.optional enableGLPK glpk
-  ++ lib.optional enableWX wxGTK32
+  ++ lib.optional enableWX wxwidgets_3_2
   ++ lib.optional enableMPI mpi
   ++ lib.optional enableLibtirpc hdf4-custom.libtirpc
   ++ lib.optional enableSzip szip;
diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
index 3b5fe45441b0..8c4d7ac369f7 100644
--- a/pkgs/games/spring/springlobby.nix
+++ b/pkgs/games/spring/springlobby.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
-  wxGTK32,
+  wxwidgets_3_2,
   openal,
   pkg-config,
   curl,
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
   buildInputs = [
-    wxGTK32
+    wxwidgets_3_2
     openal
     curl
     libtorrent-rasterbar
diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index 6b812db3a336..90b29f33d987 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -7,7 +7,7 @@ args@{
   bintools-unwrapped,
   libffi,
   libusb1,
-  wxGTK32,
+  wxwidgets_3_2,
   python3,
   gcc-arm-embedded,
   klipper,
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     avrdude
     stm32flash
     pkg-config
-    wxGTK32 # Required for bossac
+    wxwidgets_3_2 # Required for bossac
   ];
 
   configurePhase = ''
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index c1c75403d5fa..8a1fb92d513c 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -23,7 +23,7 @@
   libxaw,
   aquaterm ? false,
   withWxGTK ? false,
-  wxGTK32,
+  wxwidgets_3_2,
   fontconfig,
   gnused,
   coreutils,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     qtbase
     qtsvg
   ]
-  ++ lib.optional withWxGTK wxGTK32;
+  ++ lib.optional withWxGTK wxwidgets_3_2;
 
   postPatch = ''
     # lrelease is in qttools, not in qtbase.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4b735b0af592..81402dbf0a26 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2043,6 +2043,8 @@ mapAliases {
   wrapGradle = throw "'wrapGradle' has been removed; use `gradle-packages.wrapGradle` or `(gradle-packages.mkGradle { ... }).wrapped` instead"; # Added 2025-11-02
   wring = throw "'wring' has been removed since it has been abandoned upstream"; # Added 2025-11-07
   write_stylus = throw "'write_stylus' has been renamed to/replaced by 'styluslabs-write-bin'"; # Converted to throw 2025-10-27
+  wxGTK31 = warnAlias "'wxGTK31' has been renamed to 'wxwidgets_3_1'" wxwidgets_3_1; # Added 2026-02-12
+  wxGTK32 = warnAlias "'wxGTK32' has been renamed to 'wxwidgets_3_2'" wxwidgets_3_2; # Added 2026-02-12
   wxGTK33 = wxwidgets_3_3; # Added 2025-07-20
   wxSVG = warnAlias "'wxSVG' has been renamed to 'wxsvg'" wxsvg;
   xbrightness = throw "'xbrightness' has been removed as it is unmaintained"; # Added 2025-08-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5e2785c51cd..129b11192e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10342,7 +10342,7 @@ with pkgs;
   diffpdf = libsForQt5.callPackage ../applications/misc/diffpdf { };
 
   diff-pdf = callPackage ../applications/misc/diff-pdf {
-    wxGTK = wxGTK32;
+    wxGTK = wxwidgets_3_2;
   };
 
   mypaint-brushes1 = callPackage ../development/libraries/mypaint-brushes/1.0.nix { };
@@ -12067,7 +12067,7 @@ with pkgs;
   };
 
   wxmaxima = callPackage ../applications/science/math/wxmaxima {
-    wxGTK = wxGTK32.override {
+    wxGTK = wxwidgets_3_2.override {
       withWebKit = true;
     };
   };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 942dc19f5172..b3da3950b9dc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -604,7 +604,7 @@ with self;
     propagatedBuildInputs = [
       pkgs.pkg-config
       pkgs.gtk3
-      pkgs.wxGTK32
+      pkgs.wxwidgets_3_2
       ModulePluggable
     ];
     buildInputs = [ LWPProtocolHttps ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bcb6529dc79..b61cd0202d38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20972,7 +20972,7 @@ self: super: with self; {
   wurlitzer = callPackage ../development/python-modules/wurlitzer { };
 
   wxpython = callPackage ../development/python-modules/wxpython/4.2.nix {
-    wxGTK = pkgs.wxGTK32.override { withWebKit = true; };
+    wxGTK = pkgs.wxwidgets_3_2.override { withWebKit = true; };
   };
 
   wyoming = callPackage ../development/python-modules/wyoming { };
