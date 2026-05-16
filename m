From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ttuegel
Date: Sat, 16 May 2026 12:32:44 +0000
Message-ID: <520887.patch.85ac6ca0889b@nixpkgs.nixlore.dev>
In-Reply-To: <520887@nixpkgs.nixlore.dev>
References: <520887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520887/commits/85ac6ca0889be22cde3a573ce69b29be9666ef21
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 ci/OWNERS                                              | 10 +++++-----
 maintainers/maintainer-list.nix                        |  6 ------
 nixos/tests/sddm.nix                                   |  4 ++--
 pkgs/applications/display-managers/sddm/unwrapped.nix  |  1 -
 pkgs/applications/networking/dropbox/default.nix       |  2 +-
 pkgs/by-name/ar/arpack/package.nix                     |  1 -
 pkgs/by-name/at/ats2/package.nix                       |  1 -
 pkgs/by-name/au/audacious-bare/package.nix             |  1 -
 pkgs/by-name/bi/biber/package.nix                      |  2 +-
 pkgs/by-name/cl/clementine/package.nix                 |  2 +-
 pkgs/by-name/cm/cmake/package.nix                      |  4 +---
 pkgs/by-name/es/es/package.nix                         |  4 +---
 pkgs/by-name/fr/freetype/package.nix                   |  2 +-
 pkgs/by-name/gr/grantlee/package.nix                   |  2 +-
 pkgs/by-name/hp/hplip/package.nix                      |  2 +-
 pkgs/by-name/io/iosevka/package.nix                    |  1 -
 pkgs/by-name/ip/ipe/package.nix                        |  2 +-
 pkgs/by-name/js/jsoncpp/package.nix                    |  2 +-
 pkgs/by-name/li/libdbusmenu-qt5/package.nix            |  2 +-
 pkgs/by-name/li/libfm/package.nix                      |  2 +-
 pkgs/by-name/li/libxkbcommon_8/package.nix             |  3 +--
 pkgs/by-name/me/media-player-info/package.nix          |  2 +-
 pkgs/by-name/me/menu-cache/package.nix                 |  2 +-
 pkgs/by-name/op/openlibm/package.nix                   |  2 +-
 pkgs/by-name/op/openslp/package.nix                    |  2 +-
 pkgs/by-name/op/openspecfun/package.nix                |  2 +-
 pkgs/by-name/ot/otfcc/package.nix                      |  2 +-
 pkgs/by-name/pc/pcmanfm/package.nix                    |  2 +-
 pkgs/by-name/po/postiats-utilities/package.nix         |  2 +-
 pkgs/by-name/qu/quassel/package.nix                    |  2 +-
 pkgs/by-name/ru/rubber/package.nix                     |  1 -
 pkgs/by-name/so/source-sans-pro/package.nix            |  2 +-
 pkgs/by-name/so/source-sans/package.nix                |  2 +-
 pkgs/by-name/so/source-serif-pro/package.nix           |  2 +-
 pkgs/by-name/so/source-serif/package.nix               |  2 +-
 pkgs/by-name/su/suitesparse/package.nix                |  2 +-
 pkgs/by-name/ta/taglib/package.nix                     |  2 +-
 pkgs/by-name/ta/taglib_1/package.nix                   |  2 +-
 pkgs/by-name/ua/ua/package.nix                         |  2 +-
 pkgs/by-name/vc/vcsh/package.nix                       |  1 -
 pkgs/by-name/vo/vobsub2srt/package.nix                 |  2 +-
 pkgs/by-name/z3/z3/package.nix                         |  1 -
 pkgs/data/fonts/lohit-fonts/default.nix                |  1 -
 pkgs/development/haskell-modules/hoogle.nix            |  2 +-
 pkgs/development/libraries/gstreamer/core/default.nix  |  1 -
 pkgs/development/libraries/kde-frameworks/default.nix  |  1 -
 pkgs/development/libraries/kdsoap/default.nix          |  2 +-
 pkgs/development/libraries/pcre2/default.nix           |  2 +-
 pkgs/development/libraries/polkit-qt-1/default.nix     |  2 +-
 pkgs/development/libraries/poppler/default.nix         |  2 +-
 pkgs/development/libraries/qca/default.nix             |  2 +-
 pkgs/development/libraries/qt-5/modules/qtbase.nix     |  1 -
 pkgs/development/libraries/qt-5/qtModule.nix           |  1 -
 .../libraries/science/math/openblas/default.nix        |  2 +-
 pkgs/tools/inputmethods/ibus/default.nix               |  2 +-
 55 files changed, 46 insertions(+), 70 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 08e4c7e4238f..21863a95841b 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -277,15 +277,15 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /lib/licenses @alyssais @emilazy @jopejoe1
 
 # Qt
-/pkgs/development/libraries/qt-5 @K900 @NickCao @SuperSandro2000 @ttuegel
-/pkgs/development/libraries/qt-6 @K900 @NickCao @SuperSandro2000 @ttuegel
+/pkgs/development/libraries/qt-5 @K900 @NickCao @SuperSandro2000
+/pkgs/development/libraries/qt-6 @K900 @NickCao @SuperSandro2000
 
 # KDE Frameworks 5
-/pkgs/development/libraries/kde-frameworks @K900 @NickCao @SuperSandro2000 @ttuegel
+/pkgs/development/libraries/kde-frameworks @K900 @NickCao @SuperSandro2000
 
 # KDE / Plasma 6
-/pkgs/kde @K900 @NickCao @SuperSandro2000 @ttuegel
-/maintainers/scripts/kde @K900 @NickCao @SuperSandro2000 @ttuegel
+/pkgs/kde @K900 @NickCao @SuperSandro2000
+/maintainers/scripts/kde @K900 @NickCao @SuperSandro2000
 
 # PostgreSQL and related stuff
 /pkgs/by-name/po/postgresqlTestHook @NixOS/postgres
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f17a21790904..484a7b229503 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28388,12 +28388,6 @@
     githubId = 77488956;
     name = "Timothy Tschnitzel";
   };
-  ttuegel = {
-    email = "ttuegel@mailbox.org";
-    github = "ttuegel";
-    githubId = 563054;
-    name = "Thomas Tuegel";
-  };
   tu-maurice = {
     email = "valentin.gehrke+nixpkgs@zom.bi";
     github = "tu-maurice";
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 4a3b1321b7d6..ad51e63570e9 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -34,8 +34,8 @@
     { lib, ... }:
     {
       name = "sddm-autologin";
-      meta = with lib.maintainers; {
-        maintainers = [ ttuegel ];
+      meta = {
+        maintainers = [ ];
       };
 
       nodes.machine = {
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index 64296db0c33d..f8638fccd149 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -112,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "QML based X11 display manager";
     homepage = "https://github.com/sddm/sddm";
     maintainers = with lib.maintainers; [
-      ttuegel
       k900
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 521a530f3f00..2e399f026162 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -114,7 +114,7 @@ buildFHSEnv {
     description = "Online stored folders (daemon version)";
     homepage = "https://www.dropbox.com/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "dropbox";
   };
diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index 494e0c0db673..74ac1f449b58 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Collection of Fortran77 subroutines to solve large scale eigenvalue problems";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      ttuegel
       dotlambda
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
index 47ceaca68994..ea804a173894 100644
--- a/pkgs/by-name/at/ats2/package.nix
+++ b/pkgs/by-name/at/ats2/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      ttuegel
       bbarker
     ];
   };
diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
index 1facef24df22..26db7531e2fe 100644
--- a/pkgs/by-name/au/audacious-bare/package.nix
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     mainProgram = "audacious";
     maintainers = with lib.maintainers; [
       ramkromberg
-      ttuegel
       thiagokokada
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/bi/biber/package.nix b/pkgs/by-name/bi/biber/package.nix
index a194682bcd7b..c1e5efd3b58b 100644
--- a/pkgs/by-name/bi/biber/package.nix
+++ b/pkgs/by-name/bi/biber/package.nix
@@ -73,7 +73,7 @@ perlPackages.buildPerlModule {
     description = "Backend for BibLaTeX";
     license = biberSource.meta.license;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     mainProgram = "biber";
   };
 }
diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index 672eb96a2b53..c4b29ef4bb63 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -151,6 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "clementine";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 0f116ddd80e9..af7a9c13d064 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -205,9 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://cmake.org/cmake/help/v${lib.versions.majorMinor finalAttrs.version}/release/${lib.versions.majorMinor finalAttrs.version}.html";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      ttuegel
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "cmake";
     broken = (qt5UI && stdenv.hostPlatform.isDarwin);
diff --git a/pkgs/by-name/es/es/package.nix b/pkgs/by-name/es/es/package.nix
index a3cb8f51ba2c..f3f8cac014f0 100644
--- a/pkgs/by-name/es/es/package.nix
+++ b/pkgs/by-name/es/es/package.nix
@@ -39,9 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://wryun.github.io/es-shell/";
     license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [
-      ttuegel
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 6146ce0d8cc1..76ffe6324cf2 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -148,6 +148,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus; # or the FreeType License (BSD + advertising clause)
     platforms = lib.platforms.all;
     pkgConfigModules = [ "freetype2" ];
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/gr/grantlee/package.nix b/pkgs/by-name/gr/grantlee/package.nix
index a32612b986e7..fac0814c1492 100644
--- a/pkgs/by-name/gr/grantlee/package.nix
+++ b/pkgs/by-name/gr/grantlee/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
       and the design of Django is reused in Grantlee.'';
 
     homepage = "https://github.com/steveire/grantlee";
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     license = lib.licenses.lgpl21;
     inherit (qt5.qtbase.meta) platforms;
   };
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 0d2668a79dd9..0c06677b14f5 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -358,6 +358,6 @@ python3Packages.buildPythonApplication {
           gpl2Plus
         ];
     platforms = lib.attrNames hplipPlatforms;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index 11db7ce5dee8..0c117faed086 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -147,7 +147,6 @@ buildNpmPackage rec {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      ttuegel
       lunik1
     ];
   };
diff --git a/pkgs/by-name/ip/ipe/package.nix b/pkgs/by-name/ip/ipe/package.nix
index e72d1455778e..48e6dfc8decc 100644
--- a/pkgs/by-name/ip/ipe/package.nix
+++ b/pkgs/by-name/ip/ipe/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       It supports making small figures for inclusion into LaTeX-documents
       as well as presentations in PDF.
     '';
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/js/jsoncpp/package.nix b/pkgs/by-name/js/jsoncpp/package.nix
index b2961ed1516f..dc3d94b78260 100644
--- a/pkgs/by-name/js/jsoncpp/package.nix
+++ b/pkgs/by-name/js/jsoncpp/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/open-source-parsers/jsoncpp";
     description = "C++ library for interacting with JSON";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/li/libdbusmenu-qt5/package.nix b/pkgs/by-name/li/libdbusmenu-qt5/package.nix
index 6006818ae947..126c89c91404 100644
--- a/pkgs/by-name/li/libdbusmenu-qt5/package.nix
+++ b/pkgs/by-name/li/libdbusmenu-qt5/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://launchpad.net/libdbusmenu-qt";
     description = "Provides a Qt implementation of the DBusMenu spec";
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     inherit (libsForQt5.qtbase.meta) platforms;
     license = lib.licenses.lgpl2;
   };
diff --git a/pkgs/by-name/li/libfm/package.nix b/pkgs/by-name/li/libfm/package.nix
index d2adc4e3ccaa..4ef3af6c21d4 100644
--- a/pkgs/by-name/li/libfm/package.nix
+++ b/pkgs/by-name/li/libfm/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blog.lxde.org/category/pcmanfm/";
     license = lib.licenses.lgpl21Plus;
     description = "Glib-based library for file management";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 364e08c46186..caed48e59c02 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -96,8 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xkbcommon.org";
     changelog = "https://github.com/xkbcommon/libxkbcommon/blob/xkbcommon-${finalAttrs.version}/NEWS.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ttuegel
+    maintainers = [
     ];
     mainProgram = "xkbcli";
     platforms = with lib.platforms; unix;
diff --git a/pkgs/by-name/me/media-player-info/package.nix b/pkgs/by-name/me/media-player-info/package.nix
index 65202e6e3f5b..acd071feadd8 100644
--- a/pkgs/by-name/me/media-player-info/package.nix
+++ b/pkgs/by-name/me/media-player-info/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Repository of data files describing media player capabilities";
     homepage = "https://www.freedesktop.org/wiki/Software/media-player-info/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux;
   };
 })
diff --git a/pkgs/by-name/me/menu-cache/package.nix b/pkgs/by-name/me/menu-cache/package.nix
index 85ee7b390a16..1fa0e80dff11 100644
--- a/pkgs/by-name/me/menu-cache/package.nix
+++ b/pkgs/by-name/me/menu-cache/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library to read freedesktop.org menu files";
     homepage = "https://github.com/lxde/menu-cache";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/op/openlibm/package.nix b/pkgs/by-name/op/openlibm/package.nix
index 9aad235689c4..255f8de3f1b0 100644
--- a/pkgs/by-name/op/openlibm/package.nix
+++ b/pkgs/by-name/op/openlibm/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High quality system independent, portable, open source libm implementation";
     homepage = "https://openlibm.org/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/op/openslp/package.nix b/pkgs/by-name/op/openslp/package.nix
index b17ff1c59678..7186fb216958 100644
--- a/pkgs/by-name/op/openslp/package.nix
+++ b/pkgs/by-name/op/openslp/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://www.openslp.org/";
     description = "Open-source implementation of the IETF Service Location Protocol";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     # never built on aarch64-darwin since first introduction in nixpkgs
diff --git a/pkgs/by-name/op/openspecfun/package.nix b/pkgs/by-name/op/openspecfun/package.nix
index 17150dc037d5..960a0c61ad9a 100644
--- a/pkgs/by-name/op/openspecfun/package.nix
+++ b/pkgs/by-name/op/openspecfun/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Collection of special mathematical functions";
     homepage = "https://github.com/JuliaLang/openspecfun";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ot/otfcc/package.nix b/pkgs/by-name/ot/otfcc/package.nix
index 6f7b69697197..8b02a2f266c7 100644
--- a/pkgs/by-name/ot/otfcc/package.nix
+++ b/pkgs/by-name/ot/otfcc/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/caryll/otfcc";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index 5c55366879e7..ed916d3ffb9b 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blog.lxde.org/category/pcmanfm/";
     license = lib.licenses.gpl2Plus;
     description = "File manager with GTK interface";
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "pcmanfm";
   };
diff --git a/pkgs/by-name/po/postiats-utilities/package.nix b/pkgs/by-name/po/postiats-utilities/package.nix
index c4483426e120..f601055440b9 100644
--- a/pkgs/by-name/po/postiats-utilities/package.nix
+++ b/pkgs/by-name/po/postiats-utilities/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Hibou57/PostiATS-Utilities";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/qu/quassel/package.nix b/pkgs/by-name/qu/quassel/package.nix
index 27ce28dbf961..9feaac5b1806 100644
--- a/pkgs/by-name/qu/quassel/package.nix
+++ b/pkgs/by-name/qu/quassel/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
       as WeeChat, but graphical (based on Qt4/KDE4 or Qt5/KF5).
     '';
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     mainProgram =
       if monolithic then
         "quassel"
diff --git a/pkgs/by-name/ru/rubber/package.nix b/pkgs/by-name/ru/rubber/package.nix
index 0d2936191ea4..d2c56b3eda7c 100644
--- a/pkgs/by-name/ru/rubber/package.nix
+++ b/pkgs/by-name/ru/rubber/package.nix
@@ -58,7 +58,6 @@ pypkgs.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     homepage = "https://gitlab.com/latex-rubber/rubber";
     maintainers = with lib.maintainers; [
-      ttuegel
       peterhoeg
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/so/source-sans-pro/package.nix b/pkgs/by-name/so/source-sans-pro/package.nix
index fe0020d3b2dd..648c0100c015 100644
--- a/pkgs/by-name/so/source-sans-pro/package.nix
+++ b/pkgs/by-name/so/source-sans-pro/package.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Sans serif font family for user interface environments (version of Source Sans before being renamed)";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/source-sans/package.nix b/pkgs/by-name/so/source-sans/package.nix
index 4164f6a45cb9..22e3539ff6a2 100644
--- a/pkgs/by-name/so/source-sans/package.nix
+++ b/pkgs/by-name/so/source-sans/package.nix
@@ -28,6 +28,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Sans serif font family for user interface environments";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/source-serif-pro/package.nix b/pkgs/by-name/so/source-serif-pro/package.nix
index 761430c55b49..9eab64c81c0a 100644
--- a/pkgs/by-name/so/source-serif-pro/package.nix
+++ b/pkgs/by-name/so/source-serif-pro/package.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Typeface for setting text in many sizes, weights, and languages. Designed to complement Source Sans";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/source-serif/package.nix b/pkgs/by-name/so/source-serif/package.nix
index 10d5173a4e99..b9643d8e50dc 100644
--- a/pkgs/by-name/so/source-serif/package.nix
+++ b/pkgs/by-name/so/source-serif/package.nix
@@ -28,6 +28,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Typeface for setting text in many sizes, weights, and languages. Designed to complement Source Sans";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index 4cb0c4260e6c..761fec746167 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -114,7 +114,7 @@ effectiveStdenv.mkDerivation rec {
       gpl2Plus
       lgpl21Plus
     ];
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 4d1e30b71e26..7c6b2fca01b5 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Only
       mpl11
     ];
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     pkgConfigModules = [
       "taglib"
       "taglib_c"
diff --git a/pkgs/by-name/ta/taglib_1/package.nix b/pkgs/by-name/ta/taglib_1/package.nix
index 219cb617f7c7..72ced5301a8b 100644
--- a/pkgs/by-name/ta/taglib_1/package.nix
+++ b/pkgs/by-name/ta/taglib_1/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Only
       mpl11
     ];
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     pkgConfigModules = [
       "taglib"
       "taglib_c"
diff --git a/pkgs/by-name/ua/ua/package.nix b/pkgs/by-name/ua/ua/package.nix
index e2a3340cc2ab..3f40a1acb406 100644
--- a/pkgs/by-name/ua/ua/package.nix
+++ b/pkgs/by-name/ua/ua/package.nix
@@ -35,6 +35,6 @@ buildGoModule {
     homepage = "https://github.com/sloonz/ua";
     license = lib.licenses.isc;
     description = "Universal Aggregator";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/vc/vcsh/package.nix b/pkgs/by-name/vc/vcsh/package.nix
index a0a31822353b..fc141b1777b4 100644
--- a/pkgs/by-name/vc/vcsh/package.nix
+++ b/pkgs/by-name/vc/vcsh/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/RichiH/vcsh/blob/v${finalAttrs.version}/changelog";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      ttuegel
       alerque
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/vo/vobsub2srt/package.nix b/pkgs/by-name/vo/vobsub2srt/package.nix
index 753617b8ad91..f0381d13e084 100644
--- a/pkgs/by-name/vo/vobsub2srt/package.nix
+++ b/pkgs/by-name/vo/vobsub2srt/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     description = "Converts VobSub subtitles into SRT subtitles";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     mainProgram = "vobsub2srt";
   };
 }
diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 8051e68562cb..30a177ebc7a4 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -178,7 +178,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      ttuegel
       numinit
     ];
     pkgConfigModules = lib.optionals useCmakeBuild [ "z3" ];
diff --git a/pkgs/data/fonts/lohit-fonts/default.nix b/pkgs/data/fonts/lohit-fonts/default.nix
index 58c83ec56640..8a00810589c7 100644
--- a/pkgs/data/fonts/lohit-fonts/default.nix
+++ b/pkgs/data/fonts/lohit-fonts/default.nix
@@ -131,7 +131,6 @@ let
         homepage = "https://pagure.io/lohit";
         maintainers = [
           lib.maintainers.mathnerd314
-          lib.maintainers.ttuegel
         ];
         # Set a non-zero priority to allow easy overriding of the
         # fontconfig configuration files.
diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index 877fb974c887..eb8ecf2d0ea9 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -144,6 +144,6 @@ buildPackages.stdenv.mkDerivation (finalAttrs: {
     description = "Local Hoogle database";
     platforms = ghc.meta.platforms;
     hydraPlatforms = with lib.platforms; none;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 4bf0b650b0b9..05409199e303 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -157,7 +157,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       tmarkus
-      ttuegel
     ];
   };
 })
diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 702a7f53b745..98dcca16d9f5 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -32,7 +32,6 @@
 
 let
   maintainers = with lib.maintainers; [
-    ttuegel
     nyanloutre
   ];
   license = with lib.licenses; [
diff --git a/pkgs/development/libraries/kdsoap/default.nix b/pkgs/development/libraries/kdsoap/default.nix
index fd1d957fe076..ed3385434696 100644
--- a/pkgs/development/libraries/kdsoap/default.nix
+++ b/pkgs/development/libraries/kdsoap/default.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation rec {
       gpl3
       lgpl21
     ];
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 88d6cedb39f5..72bdfea351c2 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.pcre.org/";
     description = "Perl Compatible Regular Expressions";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     pkgConfigModules = [
       "libpcre2-posix"
diff --git a/pkgs/development/libraries/polkit-qt-1/default.nix b/pkgs/development/libraries/polkit-qt-1/default.nix
index 7d1d8a9d9e92..6282a4df8daf 100644
--- a/pkgs/development/libraries/polkit-qt-1/default.nix
+++ b/pkgs/development/libraries/polkit-qt-1/default.nix
@@ -29,7 +29,7 @@ mkDerivation rec {
 
   meta = {
     description = "Qt wrapper around PolKit";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 686d4a3715e3..42995b15d25c 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -188,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = with lib.licenses; [ gpl2Plus ];
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
     pkgConfigModules = [
       "poppler"
diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
index 6c70f1858c9c..c6fa19a0033f 100644
--- a/pkgs/development/libraries/qca/default.nix
+++ b/pkgs/development/libraries/qca/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Qt Cryptographic Architecture";
     homepage = "https://invent.kde.org/libraries/qca";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = lib.licenses.lgpl21Plus;
     platforms = with lib.platforms; unix;
   };
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 1be9cf974bbe..c1e05d0a8b62 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -603,7 +603,6 @@ stdenv.mkDerivation (
         ];
         maintainers = with lib.maintainers; [
           qknight
-          ttuegel
           bkchr
         ];
         pkgConfigModules = [
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index d37e11aa9efe..db3519cdda51 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -116,7 +116,6 @@ mkDerivation (
       ];
       maintainers = with maintainers; [
         qknight
-        ttuegel
         bkchr
       ];
       platforms = platforms.unix;
diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 6274578cfcdf..9d5d2b4449fd 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -337,7 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     homepage = "https://github.com/OpenMathLib/OpenBLAS";
     platforms = lib.attrNames configs;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     pkgConfigModules = [
       "openblas"
       "blas"
diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 4437b30dc434..8e8502ff557a 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -238,6 +238,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     mainProgram = "ibus";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
