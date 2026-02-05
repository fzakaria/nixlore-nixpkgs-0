From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] various: rename references from libXft to libxft
Date: Thu, 05 Feb 2026 21:16:06 +0000
Message-ID: <487427.patch.3c289c8179da@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/3c289c8179da32069b29dd4a66a2f423a314adb4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/rakarrack/default.nix               | 4 ++--
 pkgs/applications/editors/emacs/make-emacs.nix              | 4 ++--
 pkgs/applications/graphics/inkscape/default.nix             | 4 ++--
 pkgs/applications/graphics/sxiv/default.nix                 | 4 ++--
 .../terminal-emulators/rxvt-unicode/default.nix             | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/applications/window-managers/lemonbar/xft.nix          | 4 ++--
 pkgs/applications/window-managers/tabbed/default.nix        | 4 ++--
 pkgs/by-name/ae/aeolus/package.nix                          | 4 ++--
 pkgs/by-name/an/andyetitmoves/package.nix                   | 4 ++--
 pkgs/by-name/be/berry/package.nix                           | 4 ++--
 pkgs/by-name/be/bevelbar/package.nix                        | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ci/cinelerra/package.nix                       | 4 ++--
 pkgs/by-name/cw/cwm/package.nix                             | 4 ++--
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix           | 4 ++--
 pkgs/by-name/dm/dmenu-rs/package.nix                        | 4 ++--
 pkgs/by-name/dm/dmenu/package.nix                           | 4 ++--
 pkgs/by-name/dw/dwm/package.nix                             | 4 ++--
 pkgs/by-name/dz/dzen2/package.nix                           | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/eb/ebumeter/package.nix                        | 4 ++--
 pkgs/by-name/ed/edit/package.nix                            | 4 ++--
 pkgs/by-name/fl/fltk_1_3/package.nix                        | 4 ++--
 pkgs/by-name/fl/fltk_1_4/package.nix                        | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                         | 4 ++--
 pkgs/by-name/fo/fox/package.nix                             | 4 ++--
 pkgs/by-name/fo/fox_1_6/package.nix                         | 4 ++--
 pkgs/by-name/fv/fvwm2/package.nix                           | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/gn/gnustep-back/package.nix                    | 4 ++--
 pkgs/by-name/go/gorilla-bin/package.nix                     | 4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                       | 4 ++--
 pkgs/by-name/he/herbe/package.nix                           | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                    | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/in/infamousPlugins/package.nix                 | 4 ++--
 pkgs/by-name/ja/jaaa/package.nix                            | 4 ++--
 pkgs/by-name/ja/japa/package.nix                            | 4 ++--
 pkgs/by-name/je/jed/package.nix                             | 4 ++--
 pkgs/by-name/ka/katriawm/package.nix                        | 4 ++--
 pkgs/by-name/li/libclxclient/package.nix                    | 6 +++---
 pkgs/by-name/li/libmatchbox/package.nix                     | 4 ++--
 pkgs/by-name/li/libxft/package.nix                          | 2 +-
 pkgs/by-name/lu/lukesmithxyz-st/package.nix                 | 4 ++--
 pkgs/by-name/mc/mcaimi-st/package.nix                       | 4 ++--
 pkgs/by-name/ml/mlterm/package.nix                          | 4 ++--
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/no/notion/package.nix                          | 4 ++--
 pkgs/by-name/ns/nsxiv/package.nix                           | 4 ++--
 pkgs/by-name/nt/ntk/package.nix                             | 4 ++--
 pkgs/by-name/ox/oxwm/package.nix                            | 4 ++--
 pkgs/by-name/pa/pango/package.nix                           | 4 ++--
 pkgs/by-name/pc/pcmanx-gtk2/package.nix                     | 4 ++--
 pkgs/by-name/pe/pekwm/package.nix                           | 4 ++--
 pkgs/by-name/pi/pinentry-dmenu/package.nix                  | 4 ++--
 pkgs/by-name/pm/pmenu/package.nix                           | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix              | 4 ++--
 pkgs/by-name/ra/ragnarwm/package.nix                        | 4 ++--
 pkgs/by-name/ra/ratpoison/package.nix                       | 4 ++--
 pkgs/by-name/rk/rkrlv2/package.nix                          | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/se/sent/package.nix                            | 4 ++--
 pkgs/by-name/sh/shod/package.nix                            | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                       | 4 ++--
 pkgs/by-name/sp/spectrwm/package.nix                        | 4 ++--
 pkgs/by-name/st/st-snazzy/package.nix                       | 4 ++--
 pkgs/by-name/st/st/package.nix                              | 4 ++--
 pkgs/by-name/st/stw/package.nix                             | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                           | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/te/ted/package.nix                             | 4 ++--
 pkgs/by-name/ut/utox/package.nix                            | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/wi/windowlab/package.nix                       | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix                     | 4 ++--
 pkgs/by-name/wm/wmfs/package.nix                            | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                            | 4 ++--
 pkgs/by-name/wo/wordgrinder/package.nix                     | 6 +++---
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xf/xfd/package.nix                             | 2 +-
 pkgs/by-name/xf/xfig/package.nix                            | 4 ++--
 pkgs/by-name/xf/xfractint/package.nix                       | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                         | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                            | 4 ++--
 pkgs/by-name/xm/xmenu/package.nix                           | 4 ++--
 pkgs/by-name/xn/xnotify/package.nix                         | 4 ++--
 pkgs/by-name/xp/xprompt/package.nix                         | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                    | 4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix                     | 4 ++--
 pkgs/by-name/xs/xst/package.nix                             | 4 ++--
 pkgs/by-name/zi/zita-at1/package.nix                        | 4 ++--
 pkgs/development/libraries/libopenshot-audio/default.nix    | 4 ++--
 pkgs/development/libraries/tk/generic.nix                   | 4 ++--
 pkgs/development/ocaml-modules/graphics/default.nix         | 4 ++--
 97 files changed, 194 insertions(+), 194 deletions(-)

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
index 7bbc20ac0c4c..5bd5f4df19c6 100644
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ b/pkgs/applications/audio/rakarrack/default.nix
@@ -6,7 +6,7 @@
   alsa-utils,
   fltk,
   libjack2,
-  libXft,
+  libxft,
   libXpm,
   libjpeg,
   libpng,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     alsa-utils
     fltk
     libjack2
-    libXft
+    libxft
     libXpm
     libjpeg
     libpng
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 45693642de3d..d386c88eee60 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -32,7 +32,7 @@
   jansson,
   libxaw,
   libxcursor,
-  libXft,
+  libxft,
   libXi,
   libXpm,
   libXrandr,
@@ -347,7 +347,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
   ]
   ++ lib.optionals (withX && !withCairo) [
-    libXft
+    libxft
   ]
   ++ lib.optionals withXinput2 [
     libXi
diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index a54fc5d1685c..9d3738d17752 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -32,7 +32,7 @@
   libsigcxx,
   libvisio,
   libwpg,
-  libXft,
+  libxft,
   libxml2,
   libxslt,
   readline,
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsigcxx
     libvisio
     libwpg
-    libXft
+    libxft
     libxml2
     libxslt
     readline
diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
index 4fcd2792617e..a4d12da344e4 100644
--- a/pkgs/applications/graphics/sxiv/default.nix
+++ b/pkgs/applications/graphics/sxiv/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libXft,
+  libxft,
   imlib2,
   giflib,
   libexif,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   preBuild = lib.optionalString (conf != null) "cp ${configFile} config.def.h";
 
   buildInputs = [
-    libXft
+    libxft
     imlib2
     giflib
     libexif
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index e35d12018500..d079572be705 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -6,7 +6,7 @@
   makeDesktopItem,
   libx11,
   libXt,
-  libXft,
+  libxft,
   libXrender,
   libxext,
   ncurses,
@@ -68,7 +68,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libXt
-    libXft
+    libxft
     ncurses # required to build the terminfo file
     fontconfig
     freetype
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index a833c10f7531..40323285408e 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -12,7 +12,7 @@
   libxau,
   libxdmcp,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXmu,
   libXpm,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libxau
     libxdmcp
     libxext
-    libXft
+    libxft
     libXinerama
     libXmu
     libXpm
diff --git a/pkgs/applications/window-managers/lemonbar/xft.nix b/pkgs/applications/window-managers/lemonbar/xft.nix
index d2fb54a330ea..f288bf4ee0fb 100644
--- a/pkgs/applications/window-managers/lemonbar/xft.nix
+++ b/pkgs/applications/window-managers/lemonbar/xft.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   perl,
   libxcb,
-  libXft,
+  libxft,
 }:
 
 stdenv.mkDerivation {
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libxcb
-    libXft
+    libxft
     perl
   ];
 
diff --git a/pkgs/applications/window-managers/tabbed/default.nix b/pkgs/applications/window-managers/tabbed/default.nix
index 12d0b016468b..d1fb089ca0f1 100644
--- a/pkgs/applications/window-managers/tabbed/default.nix
+++ b/pkgs/applications/window-managers/tabbed/default.nix
@@ -4,7 +4,7 @@
   fetchgit,
   xorgproto,
   libx11,
-  libXft,
+  libxft,
   customConfig ? null,
   patches ? [ ],
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXft
+    libxft
   ];
 
   makeFlags = [ "CC:=$(CC)" ];
diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
index babd63741ee0..e3cc65c2494c 100644
--- a/pkgs/by-name/ae/aeolus/package.nix
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -8,7 +8,7 @@
   libjack2,
   libclxclient,
   libx11,
-  libXft,
+  libxft,
   readline,
   aeolus-stops,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libjack2
     libclxclient
     libx11
-    libXft
+    libxft
     readline
   ];
 
diff --git a/pkgs/by-name/an/andyetitmoves/package.nix b/pkgs/by-name/an/andyetitmoves/package.nix
index 26da0061a9f0..5f680c234fd9 100644
--- a/pkgs/by-name/an/andyetitmoves/package.nix
+++ b/pkgs/by-name/an/andyetitmoves/package.nix
@@ -6,7 +6,7 @@
   libogg,
   libtheora,
   SDL,
-  libXft,
+  libxft,
   SDL_image,
   zlib,
   libx11,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     libogg
     libtheora
     SDL
-    libXft
+    libxft
     SDL_image
     zlib
     libx11
diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
index dc0e86a7d428..8d82fb095f87 100644
--- a/pkgs/by-name/be/berry/package.nix
+++ b/pkgs/by-name/be/berry/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   makeDesktopItem,
   pkg-config,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     fontconfig
     freetype
diff --git a/pkgs/by-name/be/bevelbar/package.nix b/pkgs/by-name/be/bevelbar/package.nix
index 592f750e9663..f74f9c09d6f4 100644
--- a/pkgs/by-name/be/bevelbar/package.nix
+++ b/pkgs/by-name/be/bevelbar/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXrandr,
   gitUpdater,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXrandr
   ];
 
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index c95f0b419b20..52dbfa485d9d 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libtirpc,
   motif,
-  libXft,
+  libxft,
   xbitmaps,
   libjpeg,
   libXmu,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libtirpc
     motif
-    libXft
+    libxft
     xbitmaps
     libjpeg
     libXmu
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index e7c010260fe2..b6f1f9d1fc39 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -30,7 +30,7 @@
   libXv,
   libXi,
   libx11,
-  libXft,
+  libxft,
   xorgproto,
   libtheora,
   libpng,
@@ -101,7 +101,7 @@ stdenv.mkDerivation {
     libXv
     libXi
     libx11
-    libXft
+    libxft
     xorgproto
     libtheora
     libpng
diff --git a/pkgs/by-name/cw/cwm/package.nix b/pkgs/by-name/cw/cwm/package.nix
index 66c1b38e5741..57d658884acf 100644
--- a/pkgs/by-name/cw/cwm/package.nix
+++ b/pkgs/by-name/cw/cwm/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXinerama,
   libXrandr,
-  libXft,
+  libxft,
   bison,
   pkg-config,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXinerama
     libXrandr
-    libXft
+    libxft
   ];
 
   prePatch = ''sed -i "s@/usr/local@$out@" Makefile'';
diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index a9b86f59d1b2..e6139cade224 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXi,
   libXt,
-  libXft,
+  libxft,
 }:
 
 stdenv.mkDerivation {
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     libx11
     libXi
     libXt
-    libXft
+    libxft
   ];
   # build fails when run in parallel
   enableParallelBuilding = false;
diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
index ddca968f9f32..a01472a161ef 100644
--- a/pkgs/by-name/dm/dmenu-rs/package.nix
+++ b/pkgs/by-name/dm/dmenu-rs/package.nix
@@ -13,7 +13,7 @@
   # buildInputs
   expat,
   fontconfig,
-  libXft,
+  libxft,
   libXinerama,
   libxcb,
   aspell,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     expat
     fontconfig
-    libXft
+    libxft
     libXinerama
     libxcb
   ]
diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index a05b31ef0fab..7e1de074d054 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   libx11,
   libXinerama,
-  libXft,
+  libxft,
   writeText,
   # customization
   config,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libx11
     libXinerama
-    libXft
+    libxft
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
index 0549be79e625..d2ae8dd87f7f 100644
--- a/pkgs/by-name/dw/dwm/package.nix
+++ b/pkgs/by-name/dw/dwm/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   libx11,
   libXinerama,
-  libXft,
+  libxft,
   writeText,
   pkg-config,
   # customization
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXinerama
-    libXft
+    libxft
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/dz/dzen2/package.nix b/pkgs/by-name/dz/dzen2/package.nix
index 26f167783522..3f3fbfa4f429 100644
--- a/pkgs/by-name/dz/dzen2/package.nix
+++ b/pkgs/by-name/dz/dzen2/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
 }:
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXinerama
     libXpm
   ];
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 43fc3be91b82..d1ee580353b6 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -10,7 +10,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   libpulseaudio,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    libXft
+    libxft
     libXinerama
     libXrandr
     libpulseaudio
diff --git a/pkgs/by-name/eb/ebumeter/package.nix b/pkgs/by-name/eb/ebumeter/package.nix
index c619936b5512..01aa85f8a16b 100644
--- a/pkgs/by-name/eb/ebumeter/package.nix
+++ b/pkgs/by-name/eb/ebumeter/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXft,
+  libxft,
   libclthreads,
   libclxclient,
   libjack2,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libclthreads
     libclxclient
     libjack2
diff --git a/pkgs/by-name/ed/edit/package.nix b/pkgs/by-name/ed/edit/package.nix
index 3491e1182d93..7fc5627cf9c3 100644
--- a/pkgs/by-name/ed/edit/package.nix
+++ b/pkgs/by-name/ed/edit/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   cwebbin,
   libx11,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
   unzip,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
index 2ee1a42b4daa..05243024ab10 100644
--- a/pkgs/by-name/fl/fltk_1_3/package.nix
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -14,7 +14,7 @@
   libXinerama,
   libxfixes,
   libxcursor,
-  libXft,
+  libxft,
   libXrender,
 
   withGL ? true,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxfixes
     libxcursor
-    libXft
+    libxft
     libXrender
   ]
   ++ lib.optionals withCairo [
diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
index b6447987e793..3d4bddb9d512 100644
--- a/pkgs/by-name/fl/fltk_1_4/package.nix
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -14,7 +14,7 @@
   libXinerama,
   libxfixes,
   libxcursor,
-  libXft,
+  libxft,
   libXrender,
 
   withGL ? true,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxfixes
     libxcursor
-    libXft
+    libxft
     libXrender
   ]
   ++ lib.optionals withWayland [
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 87c992b60031..41f73f8ddeca 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -6,7 +6,7 @@
   freetype,
   fribidi,
   libxext,
-  libXft,
+  libxft,
   libXpm,
   libXrandr,
   libXrender,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     freetype
     fribidi
     libxext
-    libXft
+    libxft
     libXpm
     libXrandr
     libXrender
diff --git a/pkgs/by-name/fo/fox/package.nix b/pkgs/by-name/fo/fox/package.nix
index 4c50d8f77669..cea2091dda0c 100644
--- a/pkgs/by-name/fo/fox/package.nix
+++ b/pkgs/by-name/fo/fox/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxext,
   libXrandr,
-  libXft,
+  libxft,
   cups,
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libXrandr
-    libXft
+    libxft
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cups
diff --git a/pkgs/by-name/fo/fox_1_6/package.nix b/pkgs/by-name/fo/fox_1_6/package.nix
index c923687aa988..4c896632c7cf 100644
--- a/pkgs/by-name/fo/fox_1_6/package.nix
+++ b/pkgs/by-name/fo/fox_1_6/package.nix
@@ -12,7 +12,7 @@
   libGLU,
   libGL,
   libxext,
-  libXft,
+  libxft,
   libxfixes,
   mesa,
   xinput,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libXrandr
     libxext
-    libXft
+    libxft
     libGLU
     libGL
     libxfixes
diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 7a58621c3761..410a3b58f06f 100644
--- a/pkgs/by-name/fv/fvwm2/package.nix
+++ b/pkgs/by-name/fv/fvwm2/package.nix
@@ -8,7 +8,7 @@
   freetype,
   fribidi,
   libxcursor,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXt,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fribidi
     libxcursor
-    libXft
+    libxft
     libXinerama
     libXpm
     libXt
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 43c2d30de020..407d9afa164d 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libx11,
   libxcursor,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXpm,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcursor
-    libXft
+    libxft
     libXi
     libXinerama
     libXpm
diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index 3db12b924fda..f79f3a40beab 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   gnustep-gui,
-  libXft,
+  libxft,
   libXmu,
   pkg-config,
   wrapGNUstepAppsHook,
@@ -30,7 +30,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     cairo
     fontconfig
     freetype
-    libXft
+    libxft
     libXmu
   ];
 
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index 7e8def209314..a48ee03c0d54 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -4,7 +4,7 @@
   patchelf,
   lib,
   stdenv,
-  libXft,
+  libxft,
   libx11,
   freetype,
   fontconfig,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
       libPath = lib.makeLibraryPath [
-        libXft
+        libxft
         libx11
         freetype
         fontconfig
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 2a6ceeebe81a..255b9b4cc415 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -8,7 +8,7 @@
   imlib2,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXrandr,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/he/herbe/package.nix b/pkgs/by-name/he/herbe/package.nix
index 014d20b03e38..450058e2e44b 100644
--- a/pkgs/by-name/he/herbe/package.nix
+++ b/pkgs/by-name/he/herbe/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   libx11,
-  libXft,
+  libxft,
   freetype,
   patches ? [ ],
   extraLibs ? [ ],
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     freetype
   ]
   ++ extraLibs;
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index f9a5bc68cf6b..1505cd943689 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libXinerama,
   libXrandr,
-  libXft,
+  libxft,
   libXrender,
   libxdmcp,
   libxfixes,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libXinerama
     libXrandr
-    libXft
+    libxft
     libXrender
     libxdmcp
     libxfixes
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 7097499181d4..137f8ad59ff8 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -12,7 +12,7 @@
   freetype,
   libXrender,
   fontconfig,
-  libXft,
+  libxft,
   libXinerama,
   libxcursor,
   cairo,
@@ -44,7 +44,7 @@ let
     freetype
     libXrender
     fontconfig
-    libXft
+    libxft
     libXinerama
     stdenv.cc.cc
     libnotify
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 2aeb4bcbf03d..42316b9af5ef 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -22,7 +22,7 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXrandr,
@@ -79,7 +79,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxfixes
-    libXft
+    libxft
     libXinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/in/infamousPlugins/package.nix b/pkgs/by-name/in/infamousPlugins/package.nix
index f8436e2742d8..483fdaddfd72 100644
--- a/pkgs/by-name/in/infamousPlugins/package.nix
+++ b/pkgs/by-name/in/infamousPlugins/package.nix
@@ -8,7 +8,7 @@
   lv2,
   libpthread-stubs,
   libxdmcp,
-  libXft,
+  libxft,
   ntk,
   pcre,
   fftwFloat,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     lv2
     libpthread-stubs
     libxdmcp
-    libXft
+    libxft
     ntk
     pcre
     fftwFloat
diff --git a/pkgs/by-name/ja/jaaa/package.nix b/pkgs/by-name/ja/jaaa/package.nix
index 45841ed67eca..b5ca14493fb0 100644
--- a/pkgs/by-name/ja/jaaa/package.nix
+++ b/pkgs/by-name/ja/jaaa/package.nix
@@ -6,7 +6,7 @@
   libclthreads,
   libclxclient,
   libx11,
-  libXft,
+  libxft,
   libXrender,
   fftwFloat,
   libjack2,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     libclthreads
     libclxclient
     libx11
-    libXft
+    libxft
     libXrender
     fftwFloat
     libjack2
diff --git a/pkgs/by-name/ja/japa/package.nix b/pkgs/by-name/ja/japa/package.nix
index 291919db65d6..cf173725a08d 100644
--- a/pkgs/by-name/ja/japa/package.nix
+++ b/pkgs/by-name/ja/japa/package.nix
@@ -8,7 +8,7 @@
   libclthreads,
   libclxclient,
   libx11,
-  libXft,
+  libxft,
   zita-alsa-pcmi,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libclthreads
     libclxclient
     libx11
-    libXft
+    libxft
     zita-alsa-pcmi
   ];
 
diff --git a/pkgs/by-name/je/jed/package.nix b/pkgs/by-name/je/jed/package.nix
index 147f823182b9..68fb1a313283 100644
--- a/pkgs/by-name/je/jed/package.nix
+++ b/pkgs/by-name/je/jed/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gpm,
   libxext,
-  libXft,
+  libxft,
   libXt,
   ncurses5,
   slang,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gpm
     libxext
-    libXft
+    libxft
     libXt
     ncurses5
     slang
diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
index 76d245571668..7970133f394c 100644
--- a/pkgs/by-name/ka/katriawm/package.nix
+++ b/pkgs/by-name/ka/katriawm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   libx11,
-  libXft,
+  libxft,
   libXrandr,
   pkg-config,
   gitUpdater,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXrandr
   ];
 
diff --git a/pkgs/by-name/li/libclxclient/package.nix b/pkgs/by-name/li/libclxclient/package.nix
index 6bf9f016721c..93963da5de64 100644
--- a/pkgs/by-name/li/libclxclient/package.nix
+++ b/pkgs/by-name/li/libclxclient/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libclthreads,
   libx11,
-  libXft,
+  libxft,
   xorgproto,
   pkg-config,
 }:
@@ -21,13 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libclthreads
     libx11
-    libXft
+    libxft
     xorgproto
   ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${xorgproto}/include -I${libXft.dev}/include";
+  env.NIX_CFLAGS_COMPILE = "-I${xorgproto}/include -I${libxft.dev}/include";
 
   patchPhase = ''
     cd source
diff --git a/pkgs/by-name/li/libmatchbox/package.nix b/pkgs/by-name/li/libmatchbox/package.nix
index 3a0829f7c7db..11dbcb0a86fb 100644
--- a/pkgs/by-name/li/libmatchbox/package.nix
+++ b/pkgs/by-name/li/libmatchbox/package.nix
@@ -8,7 +8,7 @@
   libpng,
   libx11,
   libxext,
-  libXft,
+  libxft,
   pango,
   pkg-config,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libx11
     libxext
-    libXft
+    libxft
     pango
   ];
 
diff --git a/pkgs/by-name/li/libxft/package.nix b/pkgs/by-name/li/libxft/package.nix
index 841f907a3a5a..f26a9585c48f 100644
--- a/pkgs/by-name/li/libxft/package.nix
+++ b/pkgs/by-name/li/libxft/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "X FreeType library";
     longDescription = ''
-      libXft is the client side font rendering library, using libfreetype, libx11, and the
+      libxft is the client side font rendering library, using libfreetype, libx11, and the
       X Render extension to display anti-aliased text.
     '';
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxft";
diff --git a/pkgs/by-name/lu/lukesmithxyz-st/package.nix b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
index 807ab46c66b2..08d170cc084f 100644
--- a/pkgs/by-name/lu/lukesmithxyz-st/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
@@ -6,7 +6,7 @@
   harfbuzz,
   libx11,
   libxext,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
     harfbuzz
     libx11
     libxext
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index 5408c46f5440..62b03e0d9e00 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   libx11,
   libxext,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
   nix-update-script,
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     fontconfig
     libx11
     libxext
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
index a54accd91f4f..a6232340a0b6 100644
--- a/pkgs/by-name/ml/mlterm/package.nix
+++ b/pkgs/by-name/ml/mlterm/package.nix
@@ -44,7 +44,7 @@
     cairo = true;
   },
   libx11,
-  libXft,
+  libxft,
   cairo,
   # List of external tools to create, this default list includes all default
   # tools, as recorded on release 3.9.3.
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ]
   ++ lib.optionals enableTypeEngines.xft [
-    libXft
+    libxft
   ]
   ++ lib.optionals enableTypeEngines.cairo [
     cairo
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 4aa13c7e7b03..830a6f516257 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -8,7 +8,7 @@
   libtool,
   xbitmaps,
   libxext,
-  libXft,
+  libxft,
   libXrender,
   libXmu,
   libXt,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     libtool
     xbitmaps
     libxext
-    libXft
+    libxft
     libXrender
     libXmu
     libXt
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 26a15f2ea99b..45f10edabb9d 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -9,7 +9,7 @@
   libsm,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   lua,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXrandr
     lua
diff --git a/pkgs/by-name/ns/nsxiv/package.nix b/pkgs/by-name/ns/nsxiv/package.nix
index 6cfd8644b8af..f5742eff6f31 100644
--- a/pkgs/by-name/ns/nsxiv/package.nix
+++ b/pkgs/by-name/ns/nsxiv/package.nix
@@ -4,7 +4,7 @@
   fetchFromCodeberg,
   giflib,
   imlib2Full,
-  libXft,
+  libxft,
   libexif,
   libwebp,
   libinotify-kqueue,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     giflib
     imlib2Full
-    libXft
+    libxft
     libexif
     libwebp
   ]
diff --git a/pkgs/by-name/nt/ntk/package.nix b/pkgs/by-name/nt/ntk/package.nix
index 518ab796b8f7..8aa84895cac5 100644
--- a/pkgs/by-name/nt/ntk/package.nix
+++ b/pkgs/by-name/nt/ntk/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cairo,
   libjpeg,
-  libXft,
+  libxft,
   pkg-config,
   python3,
   wafHook,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     libjpeg
-    libXft
+    libxft
     python3
   ];
 
diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index 01f1ab26dedf..fb5658815275 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXrender,
   freetype,
   fontconfig,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXrender
     freetype
     fontconfig
diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 15951f311426..0f6edca0299a 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -18,7 +18,7 @@
   python3,
   docutils,
   x11Support ? !stdenv.hostPlatform.isDarwin,
-  libXft,
+  libxft,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
   ]
   ++ lib.optionals x11Support [
-    libXft
+    libxft
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/pc/pcmanx-gtk2/package.nix b/pkgs/by-name/pc/pcmanx-gtk2/package.nix
index 5829245c19ff..72ce2a596bdc 100644
--- a/pkgs/by-name/pc/pcmanx-gtk2/package.nix
+++ b/pkgs/by-name/pc/pcmanx-gtk2/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   gtk2,
-  libXft,
+  libxft,
   intltool,
   automake,
   autoconf,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     gtk2
-    libXft
+    libxft
     libtool
   ];
 
diff --git a/pkgs/by-name/pe/pekwm/package.nix b/pkgs/by-name/pe/pekwm/package.nix
index b6505220c17e..2ea55dc78608 100644
--- a/pkgs/by-name/pe/pekwm/package.nix
+++ b/pkgs/by-name/pe/pekwm/package.nix
@@ -6,7 +6,7 @@
   cmake,
   gnugrep,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXrandr,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxext
-    libXft
+    libxft
     libXinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/pi/pinentry-dmenu/package.nix b/pkgs/by-name/pi/pinentry-dmenu/package.nix
index e66845bc3d52..aa01657a173b 100644
--- a/pkgs/by-name/pi/pinentry-dmenu/package.nix
+++ b/pkgs/by-name/pi/pinentry-dmenu/package.nix
@@ -6,7 +6,7 @@
   gpgme,
   libx11,
   libXinerama,
-  libXft,
+  libxft,
   pkg-config,
   zlib,
   writeText,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgpg-error
     libx11
     libXinerama
-    libXft
+    libxft
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/pm/pmenu/package.nix b/pkgs/by-name/pm/pmenu/package.nix
index bdca5f155b53..9f25fd625d43 100644
--- a/pkgs/by-name/pm/pmenu/package.nix
+++ b/pkgs/by-name/pm/pmenu/package.nix
@@ -7,7 +7,7 @@
   imlib2,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrender,
   conf ? null,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXrender
   ];
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 1e43f5fce8c6..85bfe90885e4 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -78,14 +78,14 @@ buildFHSEnv rec {
       # This seems ugly - can we override `libpng = libpng12` for all `pkgs`?
       freetype = pkgs.freetype.override { libpng = libpng12; };
       fontconfig = pkgs.fontconfig.override { inherit freetype; };
-      libXft = pkgs.libxft.override { inherit freetype fontconfig; };
+      libxft = pkgs.libxft.override { inherit freetype fontconfig; };
     in
     [
       # questa requirements
       libxml2
       ncurses5
       unixODBC
-      libXft
+      libxft
       # common requirements
       freetype
       fontconfig
diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index d37329d78f70..dee88d1aa92d 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -5,7 +5,7 @@
   writeText,
   fontconfig,
   libx11,
-  libXft,
+  libxft,
   libxcursor,
   libxcomposite,
   conf ? null,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libx11
-    libXft
+    libxft
     libxcursor
     libxcomposite
   ];
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index 763842c3a349..ff4e5572b2a4 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXft,
+  libxft,
   libXi,
   libXpm,
   libXrandr,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXft
+    libxft
     libXi
     libXpm
     libXrandr
diff --git a/pkgs/by-name/rk/rkrlv2/package.nix b/pkgs/by-name/rk/rkrlv2/package.nix
index 8035b400dbfd..cad65f33b906 100644
--- a/pkgs/by-name/rk/rkrlv2/package.nix
+++ b/pkgs/by-name/rk/rkrlv2/package.nix
@@ -7,7 +7,7 @@
   fftw,
   cmake,
   libXpm,
-  libXft,
+  libxft,
   libjack2,
   libsamplerate,
   libsndfile,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXft
+    libxft
     libXpm
     lv2
     fftw
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index fd5301427827..6c9724a18e10 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -16,7 +16,7 @@
   libice,
   gtk2,
   libxext,
-  libXft,
+  libxft,
   fontconfig,
   libXrender,
   libxfixes,
@@ -44,7 +44,7 @@ let
     libice
     gtk2
     libxext
-    libXft
+    libxft
     fontconfig
     libXrender
     libxfixes
diff --git a/pkgs/by-name/se/sent/package.nix b/pkgs/by-name/se/sent/package.nix
index 7ca21eee1e09..7e5eb64ffb54 100644
--- a/pkgs/by-name/se/sent/package.nix
+++ b/pkgs/by-name/se/sent/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   farbfeld,
   libx11,
-  libXft,
+  libxft,
   makeWrapper,
   patches ? [ ],
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
   ];
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/sh/shod/package.nix b/pkgs/by-name/sh/shod/package.nix
index 8b55e7177e63..fb75de216506 100644
--- a/pkgs/by-name/sh/shod/package.nix
+++ b/pkgs/by-name/sh/shod/package.nix
@@ -5,7 +5,7 @@
   writeText,
   fontconfig,
   libx11,
-  libXft,
+  libxft,
   libXpm,
   libXrandr,
   libXrender,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libx11
-    libXft
+    libxft
     libXpm
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 558c22de8308..8c0c14ed05cc 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   xorgproto,
   libx11,
-  libXft,
+  libxft,
   libxcomposite,
   libxdamage,
   libxext,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXft
+    libxft
     libxcomposite
     libxdamage
     libxext
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index b2a5b33bddf2..cbe06d6a9dc6 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libXrandr,
   libxcursor,
-  libXft,
+  libxft,
   libXt,
   libxcb-util,
   libxcb-keysyms,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libXrandr
     libxcursor
-    libXft
+    libxft
     libXt
     libxcb-util
     libxcb-keysyms
diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
index 2e6844b1fef8..23564c3eb836 100644
--- a/pkgs/by-name/st/st-snazzy/package.nix
+++ b/pkgs/by-name/st/st-snazzy/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   harfbuzz,
   libx11,
-  libXft,
+  libxft,
   ncurses,
   gd,
   glib,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     fontconfig
     harfbuzz
     libx11
-    libXft
+    libxft
     ncurses
     gd
     glib
diff --git a/pkgs/by-name/st/st/package.nix b/pkgs/by-name/st/st/package.nix
index f8b269694bfb..60f17a610e82 100644
--- a/pkgs/by-name/st/st/package.nix
+++ b/pkgs/by-name/st/st/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXft,
+  libxft,
   ncurses,
   writeText,
   config,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXft
+    libxft
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/st/stw/package.nix b/pkgs/by-name/st/stw/package.nix
index 17f0e365e2a2..ea57845430c2 100644
--- a/pkgs/by-name/st/stw/package.nix
+++ b/pkgs/by-name/st/stw/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   fontconfig,
-  libXft,
+  libxft,
   libXrender,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     fontconfig
-    libXft
+    libxft
     libXrender
   ];
 
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 979fc6ad02e6..0a1a8ab573aa 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -5,7 +5,7 @@
   writeText,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXtst,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXi
     libXinerama
     libXtst
diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index 6fab0f3b46af..72e02825e7c4 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -36,7 +36,7 @@
   withGui ? false,
   libXpm,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libjpeg,
   libXt,
@@ -105,7 +105,7 @@ let
       libXt
       libxext
       libXpm
-      libXft
+      libxft
       libXinerama
       libjpeg
       libsm
diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index 2c91d5b065c5..643a53c86a23 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -16,7 +16,7 @@
   libpaper,
   makeWrapper,
   ghostscript,
-  libXft,
+  libxft,
 }:
 
 stdenv.mkDerivation rec {
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
     libpng
     gtk2-x11
     libpaper
-    libXft
+    libxft
   ];
 
   meta = {
diff --git a/pkgs/by-name/ut/utox/package.nix b/pkgs/by-name/ut/utox/package.nix
index 03b6946eee0c..e4398b9afdaf 100644
--- a/pkgs/by-name/ut/utox/package.nix
+++ b/pkgs/by-name/ut/utox/package.nix
@@ -16,7 +16,7 @@
   libXrender,
   fontconfig,
   libxext,
-  libXft,
+  libxft,
   libsodium,
   libopus,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libXrender
     fontconfig
     libxext
-    libXft
+    libxft
     filter-audio
     libsodium
     libopus
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index f20aa38e4886..7ae66f5c7ea8 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -29,7 +29,7 @@
   libGL,
   freetype,
   fontconfig,
-  libXft,
+  libxft,
   libXrender,
   libxcb,
   expat,
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     libxshmfence
     libXi
-    libXft
+    libxft
     libxcursor
     libxfixes
     libXScrnSaver
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 19dbb32b0ebb..45efa0f3df8f 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -10,7 +10,7 @@
   withX ? true,
   libXi,
   libXinerama,
-  libXft,
+  libxft,
   libxfixes,
   libXtst,
   libx11,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withX [
       libXi
       libXinerama
-      libXft
+      libxft
       libxfixes
       libXtst
       libx11
diff --git a/pkgs/by-name/wi/windowlab/package.nix b/pkgs/by-name/wi/windowlab/package.nix
index 583f151cad53..8349fbc67139 100644
--- a/pkgs/by-name/wi/windowlab/package.nix
+++ b/pkgs/by-name/wi/windowlab/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxext,
-  libXft,
+  libxft,
 }:
 
 let
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libxext
-    libXft
+    libxft
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index cf380ee13811..7fbd448a6433 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -8,7 +8,7 @@
   imagemagick,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXmu,
   libXpm,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXmu
     libXpm
diff --git a/pkgs/by-name/wm/wmfs/package.nix b/pkgs/by-name/wm/wmfs/package.nix
index 7ebb6002380e..47af40e07f77 100644
--- a/pkgs/by-name/wm/wmfs/package.nix
+++ b/pkgs/by-name/wm/wmfs/package.nix
@@ -7,7 +7,7 @@
   libXinerama,
   libXrandr,
   libXpm,
-  libXft,
+  libxft,
   imlib2,
 }:
 stdenv.mkDerivation {
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     libXinerama
     libXrandr
     libXpm
-    libXft
+    libxft
   ];
 
   preConfigure = "substituteInPlace configure --replace '-lxft' '-lXft'";
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index f72b5b0437e5..0c4d8a990c2a 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -5,7 +5,7 @@
   dash,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   libXrender,
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     dash
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/wo/wordgrinder/package.nix b/pkgs/by-name/wo/wordgrinder/package.nix
index bea0b9bef9d2..3dbf8c2c0670 100644
--- a/pkgs/by-name/wo/wordgrinder/package.nix
+++ b/pkgs/by-name/wo/wordgrinder/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   makeWrapper,
   lua52Packages,
-  libXft,
+  libxft,
   ncurses,
   ninja,
   readline,
@@ -51,11 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libXft
+    libxft
   ];
 
   # To be able to find <Xft.h>
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-I${libXft.dev}/include/X11";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-I${libxft.dev}/include/X11";
 
   # Binaries look for LuaFileSystem library (lfs.so) at runtime
   postInstall = ''
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index d3513621c9e3..02cf9d66e2b6 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -8,7 +8,7 @@
   libXt,
   alsa-lib,
   aalib,
-  libXft,
+  libxft,
   xorgproto,
   libv4l,
   libfs,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libx11
     libXt
-    libXft
+    libxft
     xorgproto
     libfs
     perl
diff --git a/pkgs/by-name/xf/xfd/package.nix b/pkgs/by-name/xf/xfd/package.nix
index 8c570195f841..89457f93a8c7 100644
--- a/pkgs/by-name/xf/xfd/package.nix
+++ b/pkgs/by-name/xf/xfd/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=xfd-(.*)" ]; };
 
   meta = {
-    description = "X font display utility, using either the X11 core protocol or libXft2.";
+    description = "X font display utility, using either the X11 core protocol or libxft.";
     homepage = "https://gitlab.freedesktop.org/xorg/app/xfd";
     license = lib.licenses.mitOpenGroup;
     mainProgram = "xfd";
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index 6838533ee7bd..7e929641c408 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -11,7 +11,7 @@
   libXp,
   Xaw3d,
   libxaw,
-  libXft,
+  libxft,
   fig2dev,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libXp
     Xaw3d
     libxaw
-    libXft
+    libxft
   ];
 
   # Upstream-accepted patches for C23 compatibility from Gentoo and Debian
diff --git a/pkgs/by-name/xf/xfractint/package.nix b/pkgs/by-name/xf/xfractint/package.nix
index 68c6425e0458..0fc031909258 100644
--- a/pkgs/by-name/xf/xfractint/package.nix
+++ b/pkgs/by-name/xf/xfractint/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXft,
+  libxft,
 }:
 stdenv.mkDerivation rec {
   pname = "xfractint";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
   ];
 
   configurePhase = ''
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index bfe5c9b32d84..336f4be191c3 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -4,7 +4,7 @@
   curl,
   fetchhg,
   libxext,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXtst,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     libxext
-    libXft
+    libxft
     libXi
     libXinerama
     libXtst
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 6d74a7c8ae49..1a40a98111b8 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   freetype,
   libXrender,
-  libXft,
+  libxft,
   xorgproto,
   xinput,
   libXi,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     freetype
     libXrender
-    libXft
+    libxft
     libxext
     libXtst
     libXpm
diff --git a/pkgs/by-name/xm/xmenu/package.nix b/pkgs/by-name/xm/xmenu/package.nix
index 8c4ce284b8e4..44dabec34149 100644
--- a/pkgs/by-name/xm/xmenu/package.nix
+++ b/pkgs/by-name/xm/xmenu/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   imlib2,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     imlib2
     libx11
-    libXft
+    libxft
     libXinerama
   ];
 
diff --git a/pkgs/by-name/xn/xnotify/package.nix b/pkgs/by-name/xn/xnotify/package.nix
index b0e046d7a3fc..eab1b3993111 100644
--- a/pkgs/by-name/xn/xnotify/package.nix
+++ b/pkgs/by-name/xn/xnotify/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   imlib2,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
   conf ? null,
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     imlib2
     libx11
-    libXft
+    libxft
     libXinerama
   ];
 
diff --git a/pkgs/by-name/xp/xprompt/package.nix b/pkgs/by-name/xp/xprompt/package.nix
index 3af4397fd5aa..ec0646a6bfd0 100644
--- a/pkgs/by-name/xp/xprompt/package.nix
+++ b/pkgs/by-name/xp/xprompt/package.nix
@@ -5,7 +5,7 @@
   writeText,
   fontconfig,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
   conf ? null,
   nix-update-script,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libx11
-    libXft
+    libxft
     libXinerama
   ];
 
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index e6fe6093d80b..87547c2d327c 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXrandr,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libxext
-    libXft
+    libxft
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 075f4f7192ab..eeb00bc178b6 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libxcomposite,
-  libXft,
+  libxft,
   libXmu,
   libXrandr,
   libxext,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxcomposite
-    libXft
+    libxft
     libXmu
     libXrandr
     libxext
diff --git a/pkgs/by-name/xs/xst/package.nix b/pkgs/by-name/xs/xst/package.nix
index 9cb28f1ea169..e63aefa4391f 100644
--- a/pkgs/by-name/xs/xst/package.nix
+++ b/pkgs/by-name/xs/xst/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   libx11,
   libxext,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
   nix-update-script,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libx11
     libxext
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/zi/zita-at1/package.nix b/pkgs/by-name/zi/zita-at1/package.nix
index 74dbd5877c25..2a3b3073e490 100644
--- a/pkgs/by-name/zi/zita-at1/package.nix
+++ b/pkgs/by-name/zi/zita-at1/package.nix
@@ -5,7 +5,7 @@
   cairo,
   fftwSinglePrec,
   libx11,
-  libXft,
+  libxft,
   libclthreads,
   libclxclient,
   libjack2,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     cairo
     fftwSinglePrec
     libx11
-    libXft
+    libxft
     libclthreads
     libclxclient
     libjack2
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 7468fd2bc31e..8e85a68c963c 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   pkg-config,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
           libx11
           libxcursor
           libxext
-          libXft
+          libxft
           libXinerama
           libXrandr
         ]
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 77b459ac56a9..65270be3e345 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -4,7 +4,7 @@
   src,
   pkg-config,
   tcl,
-  libXft,
+  libxft,
   zip,
   zlib,
   patches ? [ ],
@@ -80,7 +80,7 @@ tcl.mkTclDerivation {
   ];
 
   propagatedBuildInputs = [
-    libXft
+    libxft
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/ocaml-modules/graphics/default.nix b/pkgs/development/ocaml-modules/graphics/default.nix
index da407d97d0c5..8600b6082c89 100644
--- a/pkgs/development/ocaml-modules/graphics/default.nix
+++ b/pkgs/development/ocaml-modules/graphics/default.nix
@@ -4,7 +4,7 @@
   buildDunePackage,
   dune-configurator,
   libx11,
-  libXft,
+  libxft,
 }:
 
 buildDunePackage (finalAttrs: {
@@ -21,7 +21,7 @@ buildDunePackage (finalAttrs: {
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [
     libx11
-    libXft
+    libxft
   ];
 
   meta = {
