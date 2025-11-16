From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop matthewbauer
Date: Sun, 16 Nov 2025 12:34:59 +0000
Message-ID: <462219.patch.42c6232eecd4@nixpkgs.nixlore.dev>
In-Reply-To: <462219@nixpkgs.nixlore.dev>
References: <462219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462219/commits/42c6232eecd4451e6ba74546f59b40904cc10768
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                         | 6 ------
 maintainers/team-list.nix                               | 1 -
 nixos/modules/services/printing/cupsd.nix               | 2 +-
 nixos/modules/services/wayland/cage.nix                 | 2 +-
 nixos/tests/cage.nix                                    | 4 ++--
 nixos/tests/printing.nix                                | 6 ++----
 pkgs/applications/editors/emacs/sources.nix             | 1 -
 pkgs/by-name/ap/appstream-glib/package.nix              | 2 +-
 pkgs/by-name/ca/calc/package.nix                        | 2 +-
 pkgs/by-name/cu/cups/package.nix                        | 2 +-
 pkgs/by-name/do/dosbox/package.nix                      | 2 +-
 pkgs/by-name/du/duti/package.nix                        | 1 -
 pkgs/by-name/fl/flock/package.nix                       | 2 +-
 pkgs/by-name/gi/git-sizer/package.nix                   | 2 +-
 pkgs/by-name/gn/gn/package.nix                          | 1 -
 pkgs/by-name/gn/gnustep-back/package.nix                | 1 -
 pkgs/by-name/gn/gnustep-base/package.nix                | 1 -
 pkgs/by-name/gn/gnustep-gui/package.nix                 | 1 -
 pkgs/by-name/gn/gnustep-libobjc/package.nix             | 1 -
 pkgs/by-name/gn/gnustep-make/package.nix                | 1 -
 pkgs/by-name/gn/gnustep-systempreferences/package.nix   | 1 -
 pkgs/by-name/go/gorm/package.nix                        | 1 -
 pkgs/by-name/gt/gtk-mac-bundler/package.nix             | 2 +-
 pkgs/by-name/gt/gtk-mac-integration/package.nix         | 2 +-
 pkgs/by-name/gw/gworkspace/package.nix                  | 1 -
 pkgs/by-name/ht/http-parser/package.nix                 | 2 +-
 pkgs/by-name/in/inetutils/package.nix                   | 2 +-
 pkgs/by-name/jo/john/package.nix                        | 1 -
 pkgs/by-name/js/json2hcl/package.nix                    | 2 +-
 pkgs/by-name/li/libbsd/package.nix                      | 2 +-
 pkgs/by-name/li/libtapi/package.nix                     | 1 -
 pkgs/by-name/li/libtiger/package.nix                    | 2 +-
 pkgs/by-name/ni/nix-bundle/package.nix                  | 2 +-
 pkgs/by-name/ns/nsplist/package.nix                     | 2 +-
 pkgs/by-name/op/openbsm/package.nix                     | 2 +-
 pkgs/by-name/op/openpam/package.nix                     | 2 +-
 pkgs/by-name/pb/pbzx/package.nix                        | 2 +-
 pkgs/by-name/pl/plistcpp/package.nix                    | 2 +-
 pkgs/by-name/pr/projectcenter/package.nix               | 1 -
 pkgs/by-name/re/retroarch-bare/package.nix              | 1 -
 pkgs/by-name/rg/rgbds/package.nix                       | 1 -
 pkgs/by-name/un/undmg/package.nix                       | 1 -
 pkgs/by-name/wa/wasilibc/package.nix                    | 1 -
 pkgs/by-name/wa/wasmtime/package.nix                    | 1 -
 pkgs/by-name/wl/wla-dx/package.nix                      | 2 +-
 pkgs/by-name/xi/xib2nib/package.nix                     | 2 +-
 pkgs/development/compilers/emscripten/default.nix       | 1 -
 pkgs/development/libraries/gstreamer/bad/default.nix    | 2 +-
 pkgs/development/libraries/gstreamer/base/default.nix   | 2 +-
 pkgs/development/libraries/gstreamer/core/default.nix   | 1 -
 pkgs/development/libraries/gstreamer/good/default.nix   | 2 +-
 pkgs/development/libraries/gstreamer/ugly/default.nix   | 2 +-
 pkgs/development/libraries/libffi/default.nix           | 2 +-
 pkgs/development/libraries/libwpe/default.nix           | 2 +-
 pkgs/development/libraries/libwpe/fdo.nix               | 2 +-
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 2 +-
 pkgs/games/dwarf-fortress/themes/default.nix            | 1 -
 pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix       | 1 -
 pkgs/os-specific/darwin/DarwinTools/default.nix         | 2 +-
 pkgs/servers/x11/quartz-wm/default.nix                  | 2 +-
 pkgs/tools/package-management/packagekit/default.nix    | 2 +-
 61 files changed, 38 insertions(+), 70 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d57d8e157777..b118aae53606 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16209,12 +16209,6 @@
     githubId = 91502660;
     name = "Matthew LeVan";
   };
-  matthewbauer = {
-    email = "mjbauer95@gmail.com";
-    github = "matthewbauer";
-    githubId = 19036;
-    name = "Matthew Bauer";
-  };
   matthewcroughan = {
     email = "matt@croughan.sh";
     github = "MatthewCroughan";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2b5bc5a6793d..210ffba3ba71 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -137,7 +137,6 @@ with lib.maintainers;
 
   c = {
     members = [
-      matthewbauer
       mic92
     ];
     scope = "Maintain C libraries and tooling.";
diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 37e15130b8cd..0b08ce76c9ec 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -541,6 +541,6 @@ in
 
   };
 
-  meta.maintainers = with lib.maintainers; [ matthewbauer ];
+  meta.maintainers = [ ];
 
 }
diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index 954cfd8faaa8..e39e31ef6272 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -120,6 +120,6 @@ in
     systemd.defaultUnit = "graphical.target";
   };
 
-  meta.maintainers = with lib.maintainers; [ matthewbauer ];
+  meta.maintainers = [ ];
 
 }
diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index 585968b5e0e4..10fe997a71d7 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -2,8 +2,8 @@
 
 {
   name = "cage";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ matthewbauer ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.machine =
diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index f7e414100ed7..2cf12cfa807b 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -12,10 +12,8 @@ in
 
 {
   name = "printing";
-  meta = with lib.maintainers; {
-    maintainers = [
-      matthewbauer
-    ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.server =
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 60f6105abe7d..41fa77ea7d5d 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -86,7 +86,6 @@ let
               adisbladis
               jwiegley
               lovek323
-              matthewbauer
               panchoh
             ];
             "macport" = with lib.maintainers; [
diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index 1bee0504fcb8..7ea04c570994 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -96,6 +96,6 @@ stdenv.mkDerivation rec {
     homepage = "https://people.freedesktop.org/~hughsient/appstream-glib/";
     license = licenses.lgpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ca/calc/package.nix b/pkgs/by-name/ca/calc/package.nix
index b34f79a269c7..f1448e4aed11 100644
--- a/pkgs/by-name/ca/calc/package.nix
+++ b/pkgs/by-name/ca/calc/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     # The licensing situation depends on readline (see section 3 of the LGPL)
     # If linked against readline then GPLv2 otherwise LGPLv2.1
     license = if enableReadline then lib.licenses.gpl2Only else lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index cbb6616f968c..8dbfb1cb7026 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -180,7 +180,7 @@ stdenv.mkDerivation rec {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
     license = licenses.asl20;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/do/dosbox/package.nix b/pkgs/by-name/do/dosbox/package.nix
index b6a7cce40efd..50805b14229a 100644
--- a/pkgs/by-name/do/dosbox/package.nix
+++ b/pkgs/by-name/do/dosbox/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
       understand some basic concepts about the MS-DOS environment.
     '';
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "dosbox";
   };
diff --git a/pkgs/by-name/du/duti/package.nix b/pkgs/by-name/du/duti/package.nix
index f793dbc5877e..4258eaf6303b 100644
--- a/pkgs/by-name/du/duti/package.nix
+++ b/pkgs/by-name/du/duti/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation {
       user can change which application acts as the default handler for a given UTI.
     '';
     maintainers = with maintainers; [
-      matthewbauer
       n-hass
     ];
     platforms = platforms.darwin;
diff --git a/pkgs/by-name/fl/flock/package.nix b/pkgs/by-name/fl/flock/package.nix
index c571f076bb16..de759c8121dc 100644
--- a/pkgs/by-name/fl/flock/package.nix
+++ b/pkgs/by-name/fl/flock/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Cross-platform version of flock(1)";
     homepage = "https://github.com/discoteq/flock";
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     mainProgram = "flock";
     platforms = platforms.all;
     license = licenses.isc;
diff --git a/pkgs/by-name/gi/git-sizer/package.nix b/pkgs/by-name/gi/git-sizer/package.nix
index bd9e2d0cd554..f31bd25162ca 100644
--- a/pkgs/by-name/gi/git-sizer/package.nix
+++ b/pkgs/by-name/gi/git-sizer/package.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     description = "Compute various size metrics for a Git repository";
     homepage = "https://github.com/github/git-sizer";
     license = licenses.mit;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     mainProgram = "git-sizer";
   };
 }
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 286cb5d53af6..3167ceb85795 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       stesie
-      matthewbauer
       marcin-serwin
       emilylange
     ];
diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index 94b4cdf356e5..3db12b924fda 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -44,7 +44,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/gn/gnustep-base/package.nix b/pkgs/by-name/gn/gnustep-base/package.nix
index e46150706bf0..9242278746be 100644
--- a/pkgs/by-name/gn/gnustep-base/package.nix
+++ b/pkgs/by-name/gn/gnustep-base/package.nix
@@ -104,7 +104,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/gn/gnustep-gui/package.nix b/pkgs/by-name/gn/gnustep-gui/package.nix
index 5ade6dec4b51..cbeab9b74dc9 100644
--- a/pkgs/by-name/gn/gnustep-gui/package.nix
+++ b/pkgs/by-name/gn/gnustep-gui/package.nix
@@ -33,7 +33,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/gn/gnustep-libobjc/package.nix b/pkgs/by-name/gn/gnustep-libobjc/package.nix
index ed28935cf88a..7322a5346640 100644
--- a/pkgs/by-name/gn/gnustep-libobjc/package.nix
+++ b/pkgs/by-name/gn/gnustep-libobjc/package.nix
@@ -32,7 +32,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/gn/gnustep-make/package.nix b/pkgs/by-name/gn/gnustep-make/package.nix
index 03b0ead9f25b..930b42cc6774 100644
--- a/pkgs/by-name/gn/gnustep-make/package.nix
+++ b/pkgs/by-name/gn/gnustep-make/package.nix
@@ -45,7 +45,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/gn/gnustep-systempreferences/package.nix b/pkgs/by-name/gn/gnustep-systempreferences/package.nix
index 55341d4f8ab2..b7147179f7a6 100644
--- a/pkgs/by-name/gn/gnustep-systempreferences/package.nix
+++ b/pkgs/by-name/gn/gnustep-systempreferences/package.nix
@@ -27,7 +27,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/go/gorm/package.nix b/pkgs/by-name/go/gorm/package.nix
index 1e883cebca0e..64bcb5d2ad07 100644
--- a/pkgs/by-name/go/gorm/package.nix
+++ b/pkgs/by-name/go/gorm/package.nix
@@ -27,7 +27,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/gt/gtk-mac-bundler/package.nix b/pkgs/by-name/gt/gtk-mac-bundler/package.nix
index e0abdfd6fb6c..2e264f0b8487 100644
--- a/pkgs/by-name/gt/gtk-mac-bundler/package.nix
+++ b/pkgs/by-name/gt/gtk-mac-bundler/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Helper script that creates application bundles form GTK executables for macOS";
-    maintainers = [ maintainers.matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.darwin;
     homepage = "https://gitlab.gnome.org/GNOME/gtk-mac-bundler";
     license = licenses.gpl2;
diff --git a/pkgs/by-name/gt/gtk-mac-integration/package.nix b/pkgs/by-name/gt/gtk-mac-integration/package.nix
index b999d13ab46d..ce785d9abe4b 100644
--- a/pkgs/by-name/gt/gtk-mac-integration/package.nix
+++ b/pkgs/by-name/gt/gtk-mac-integration/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     description = "Provides integration for GTK applications into the Mac desktop";
     license = licenses.lgpl21;
     homepage = "https://gitlab.gnome.org/GNOME/gtk-mac-integration";
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/gw/gworkspace/package.nix b/pkgs/by-name/gw/gworkspace/package.nix
index 14ee2c6b694e..852373e609ae 100644
--- a/pkgs/by-name/gw/gworkspace/package.nix
+++ b/pkgs/by-name/gw/gworkspace/package.nix
@@ -36,7 +36,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ht/http-parser/package.nix b/pkgs/by-name/ht/http-parser/package.nix
index 6a0635e5511c..b3af51f6064b 100644
--- a/pkgs/by-name/ht/http-parser/package.nix
+++ b/pkgs/by-name/ht/http-parser/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "HTTP message parser written in C";
     homepage = "https://github.com/nodejs/http-parser";
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     license = licenses.mit;
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index ee1a08aee946..8fbddecbad06 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.gnu.org/software/inetutils/";
     license = licenses.gpl3Plus;
 
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.unix;
 
     /**
diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 231b8217a495..b1dee316ce36 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -139,7 +139,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/openwall/john/";
     maintainers = with lib.maintainers; [
       offline
-      matthewbauer
       cherrykitten
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/js/json2hcl/package.nix b/pkgs/by-name/js/json2hcl/package.nix
index e2c0ca873768..5b5cab3e8d9e 100644
--- a/pkgs/by-name/js/json2hcl/package.nix
+++ b/pkgs/by-name/js/json2hcl/package.nix
@@ -27,6 +27,6 @@ buildGoModule rec {
     mainProgram = "json2hcl";
     homepage = "https://github.com/kvz/json2hcl";
     license = licenses.mit;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libbsd/package.nix b/pkgs/by-name/li/libbsd/package.nix
index 0bc9d73d4de8..696c10d03673 100644
--- a/pkgs/by-name/li/libbsd/package.nix
+++ b/pkgs/by-name/li/libbsd/package.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     # See architectures defined in src/local-elf.h.
     badPlatforms = lib.platforms.microblaze;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
index fafa79593590..7cc4d917ad7f 100644
--- a/pkgs/by-name/li/libtapi/package.nix
+++ b/pkgs/by-name/li/libtapi/package.nix
@@ -163,7 +163,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.ncsa;
     mainProgram = "tapi";
     maintainers = with lib.maintainers; [
-      matthewbauer
       reckenrode
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/libtiger/package.nix b/pkgs/by-name/li/libtiger/package.nix
index 3a1d5b6d13fc..915d5900f0d6 100644
--- a/pkgs/by-name/li/libtiger/package.nix
+++ b/pkgs/by-name/li/libtiger/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     description = "Rendering library for Kate streams using Pango and Cairo";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ni/nix-bundle/package.nix b/pkgs/by-name/ni/nix-bundle/package.nix
index ecffd54eb676..8673f50fed3e 100644
--- a/pkgs/by-name/ni/nix-bundle/package.nix
+++ b/pkgs/by-name/ni/nix-bundle/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
       - No installation
     '';
     license = licenses.mit;
-    maintainers = [ maintainers.matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/ns/nsplist/package.nix b/pkgs/by-name/ns/nsplist/package.nix
index 5b3007d3383c..7a33d233e1ef 100644
--- a/pkgs/by-name/ns/nsplist/package.nix
+++ b/pkgs/by-name/ns/nsplist/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     description = "Parses .plist files";
     license = licenses.mit;
     platforms = platforms.unix;
diff --git a/pkgs/by-name/op/openbsm/package.nix b/pkgs/by-name/op/openbsm/package.nix
index ad66db72e64f..e7344ce386a4 100644
--- a/pkgs/by-name/op/openbsm/package.nix
+++ b/pkgs/by-name/op/openbsm/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "Implementation of Sun's Basic Security Module (BSM) security audit API and file format";
     homepage = "http://www.openbsm.org/";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ matthewbauer ];
+    maintainers = [ ];
     license = lib.licenses.bsd2;
   };
 }
diff --git a/pkgs/by-name/op/openpam/package.nix b/pkgs/by-name/op/openpam/package.nix
index fa68439a5630..52b026e5c3a8 100644
--- a/pkgs/by-name/op/openpam/package.nix
+++ b/pkgs/by-name/op/openpam/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.openpam.org";
     description = "Open source PAM library that focuses on simplicity, correctness, and cleanliness";
     platforms = platforms.unix;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     license = licenses.bsd3;
   };
 })
diff --git a/pkgs/by-name/pb/pbzx/package.nix b/pkgs/by-name/pb/pbzx/package.nix
index 4f96d27de10c..804946ad88e9 100644
--- a/pkgs/by-name/pb/pbzx/package.nix
+++ b/pkgs/by-name/pb/pbzx/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     description = "Stream parser of Apple's pbzx compression format";
     platforms = platforms.unix;
     license = licenses.gpl3;
-    maintainers = [ maintainers.matthewbauer ];
+    maintainers = [ ];
     mainProgram = "pbzx";
   };
 }
diff --git a/pkgs/by-name/pl/plistcpp/package.nix b/pkgs/by-name/pl/plistcpp/package.nix
index 73c4179960b3..7e8b60a7cfcd 100644
--- a/pkgs/by-name/pl/plistcpp/package.nix
+++ b/pkgs/by-name/pl/plistcpp/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   ];
 
   meta = with lib; {
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     description = "CPP bindings for Plist";
     license = licenses.mit;
     platforms = platforms.unix;
diff --git a/pkgs/by-name/pr/projectcenter/package.nix b/pkgs/by-name/pr/projectcenter/package.nix
index b4b54d6b1d44..fbc894c6d043 100644
--- a/pkgs/by-name/pr/projectcenter/package.nix
+++ b/pkgs/by-name/pr/projectcenter/package.nix
@@ -40,7 +40,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
-      matthewbauer
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 266ac84cbdf9..acd248241388 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -178,7 +178,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     changelog = "https://github.com/libretro/RetroArch/blob/v${version}/CHANGES.md";
     maintainers = with lib.maintainers; [
-      matthewbauer
       kolbycrouch
     ];
     teams = [ lib.teams.libretro ];
diff --git a/pkgs/by-name/rg/rgbds/package.nix b/pkgs/by-name/rg/rgbds/package.nix
index 178925285269..fdf6c673334a 100644
--- a/pkgs/by-name/rg/rgbds/package.nix
+++ b/pkgs/by-name/rg/rgbds/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation rec {
       This is a fork of the original RGBDS which aims to make the programs more like other UNIX tools.
     '';
     maintainers = with maintainers; [
-      matthewbauer
       NieDzejkob
     ];
     platforms = platforms.all;
diff --git a/pkgs/by-name/un/undmg/package.nix b/pkgs/by-name/un/undmg/package.nix
index a2b0bf006c83..868062c3dde2 100644
--- a/pkgs/by-name/un/undmg/package.nix
+++ b/pkgs/by-name/un/undmg/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3;
     mainProgram = "undmg";
     maintainers = with lib.maintainers; [
-      matthewbauer
       lnl7
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index 219d639aadd7..a8497237a871 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -70,7 +70,6 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     homepage = "https://wasi.dev";
     platforms = platforms.wasi;
     maintainers = with maintainers; [
-      matthewbauer
       rvolosatovs
       wucke13
     ];
diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 3788dee242c9..b92d2529c143 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -108,7 +108,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "wasmtime";
     maintainers = with lib.maintainers; [
       ereslibre
-      matthewbauer
       nekowinston
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
index 5156383739cb..819a1a4c4b31 100644
--- a/pkgs/by-name/wl/wla-dx/package.nix
+++ b/pkgs/by-name/wl/wla-dx/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.villehelin.com/wla.html";
     description = "Yet Another GB-Z80/Z80/6502/65C02/6510/65816/HUC6280/SPC-700 Multi Platform Cross Assembler Package";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/xi/xib2nib/package.nix b/pkgs/by-name/xi/xib2nib/package.nix
index 8fee6dbfd1a7..010965b8798f 100644
--- a/pkgs/by-name/xi/xib2nib/package.nix
+++ b/pkgs/by-name/xi/xib2nib/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   ];
 
   meta = with lib; {
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     description = "Compiles CocoaTouch .xib files into .nib";
     license = licenses.mit;
     platforms = platforms.unix;
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index adac56501409..4bd70c565f85 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -167,7 +167,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [
       qknight
-      matthewbauer
       raitobezarius
       willcohen
     ];
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 5bee93cb5124..75ada26ca68e 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -424,6 +424,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = if enableGplPlugins then licenses.gpl2Plus else licenses.lgpl2Plus;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 8e78f55d9559..c28a6cb786fe 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -202,6 +202,6 @@ stdenv.mkDerivation (finalAttrs: {
       "gstreamer-video-1.0"
     ];
     platforms = platforms.unix;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 74237baa194f..5a46d1e44d3e 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -156,7 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
     maintainers = with maintainers; [
       ttuegel
-      matthewbauer
     ];
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 052f258866c6..5966a74bd734 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -293,6 +293,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.lgpl2Plus;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index fc32fcc326b1..8a8f15470afd 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -114,6 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = if enableGplPlugins then licenses.gpl2Plus else licenses.lgpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index dbabceb5230f..adeca443d530 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://sourceware.org/libffi/";
     license = licenses.mit;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.all;
     pkgConfigModules = [ "libffi" ];
   };
diff --git a/pkgs/development/libraries/libwpe/default.nix b/pkgs/development/libraries/libwpe/default.nix
index c17c804731d3..aec45a648baa 100644
--- a/pkgs/development/libraries/libwpe/default.nix
+++ b/pkgs/development/libraries/libwpe/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "General-purpose library for WPE WebKit";
     license = licenses.bsd2;
     homepage = "https://wpewebkit.org";
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/libwpe/fdo.nix b/pkgs/development/libraries/libwpe/fdo.nix
index 789c698216c1..5e294cf078d5 100644
--- a/pkgs/development/libraries/libwpe/fdo.nix
+++ b/pkgs/development/libraries/libwpe/fdo.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     description = "Freedesktop.org backend for WPE WebKit";
     license = licenses.bsd2;
     homepage = "https://wpewebkit.org";
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index c47eda9636ee..635be737f38a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -441,7 +441,7 @@ qtModule (
     meta = with lib; {
       description = "Web engine based on the Chromium web browser";
       mainProgram = "qwebengine_convert_dict";
-      maintainers = with maintainers; [ matthewbauer ];
+      maintainers = [ ];
 
       # qtwebengine-5.15.8: "QtWebEngine can only be built for x86,
       # x86-64, ARM, Aarch64, and MIPSel architectures."
diff --git a/pkgs/games/dwarf-fortress/themes/default.nix b/pkgs/games/dwarf-fortress/themes/default.nix
index a37e07557a23..890b9a19dd5e 100644
--- a/pkgs/games/dwarf-fortress/themes/default.nix
+++ b/pkgs/games/dwarf-fortress/themes/default.nix
@@ -22,7 +22,6 @@ listToAttrs (
       meta = {
         platforms = platforms.all;
         maintainers = [
-          maintainers.matthewbauer
           maintainers.shazow
         ];
         license = licenses.unfree;
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
index e926557fc444..e4a0703b8726 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
@@ -93,7 +93,6 @@ lib.makeOverridable (
 
       meta = with lib; {
         maintainers = with maintainers; [
-          matthewbauer
           qyliss
         ];
         platforms = platforms.unix;
diff --git a/pkgs/os-specific/darwin/DarwinTools/default.nix b/pkgs/os-specific/darwin/DarwinTools/default.nix
index 1473a664574a..30879d378661 100644
--- a/pkgs/os-specific/darwin/DarwinTools/default.nix
+++ b/pkgs/os-specific/darwin/DarwinTools/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    maintainers = [ lib.maintainers.matthewbauer ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
index 69623ae0507f..185cf1831f5a 100644
--- a/pkgs/servers/x11/quartz-wm/default.nix
+++ b/pkgs/servers/x11/quartz-wm/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     license = lib.licenses.apple-psl20;
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ matthewbauer ];
+    maintainers = [ ];
     mainProgram = "quartz-wm";
   };
 })
diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
index e96438dd4f23..1577b56c11ed 100644
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -118,6 +118,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/PackageKit/PackageKit";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ matthewbauer ];
+    maintainers = [ ];
   };
 }
