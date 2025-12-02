From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] maintainers: drop hdrinka
Date: Tue, 02 Dec 2025 20:48:30 +0000
Message-ID: <467259.patch.4a305983c766@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/4a305983c766a0454a94626f15740f01be7ffa97
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 1 out of 266 maintainer pings in the least 180 days.
---
 maintainers/maintainer-list.nix                             | 6 ------
 maintainers/team-list.nix                                   | 1 -
 nixos/modules/services/networking/nsd.nix                   | 2 --
 pkgs/applications/graphics/hugin/default.nix                | 1 -
 pkgs/applications/graphics/luminance-hdr/default.nix        | 1 -
 pkgs/applications/networking/irc/communi/default.nix        | 1 -
 pkgs/applications/networking/znc/modules.nix                | 2 --
 pkgs/by-name/at/attract-mode/package.nix                    | 1 -
 pkgs/by-name/ba/backblaze-b2/package.nix                    | 1 -
 pkgs/by-name/cd/cdi2iso/package.nix                         | 1 -
 pkgs/by-name/ep/ephemeralpg/package.nix                     | 1 -
 pkgs/by-name/ma/mapnik/package.nix                          | 1 -
 pkgs/by-name/os/osm-gps-map/package.nix                     | 1 -
 pkgs/by-name/pc/pcsx2/package.nix                           | 1 -
 pkgs/by-name/qt/qtpass/package.nix                          | 1 -
 pkgs/by-name/re/retrofe/package.nix                         | 1 -
 pkgs/by-name/wo/woff2/package.nix                           | 1 -
 pkgs/development/libraries/libcommuni/default.nix           | 1 -
 .../python-modules/phx-class-registry/default.nix           | 4 +---
 pkgs/servers/dns/nsd/default.nix                            | 1 -
 20 files changed, 1 insertion(+), 29 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 36556f1fdefa..f46ce30646e3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10641,12 +10641,6 @@
     githubId = 137852;
     name = "Hraban Luyat";
   };
-  hrdinka = {
-    email = "c.nix@hrdinka.at";
-    github = "hrdinka";
-    githubId = 1436960;
-    name = "Christoph Hrdinka";
-  };
   hrhino = {
     email = "hora.rhino@gmail.com";
     github = "hrhino";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 49d7f8098484..96b132615084 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -548,7 +548,6 @@ with lib.maintainers;
   libretro = {
     members = [
       aanderse
-      hrdinka
       thiagokokada
     ];
     scope = "Maintain Libretro, RetroArch and related packages.";
diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index 46d9d084d7d7..6100f71563f4 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -1047,6 +1047,4 @@ in
     };
 
   };
-
-  meta.maintainers = with lib.maintainers; [ hrdinka ];
 }
diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
index f5b4d5509a23..618fcc99d259 100644
--- a/pkgs/applications/graphics/hugin/default.nix
+++ b/pkgs/applications/graphics/hugin/default.nix
@@ -95,7 +95,6 @@ stdenv.mkDerivation rec {
     homepage = "https://hugin.sourceforge.io/";
     description = "Toolkit for stitching photographs and assembling panoramas, together with an easy to use graphical front end";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ hrdinka ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/applications/graphics/luminance-hdr/default.nix b/pkgs/applications/graphics/luminance-hdr/default.nix
index 12fbce05b962..6744c10d171e 100644
--- a/pkgs/applications/graphics/luminance-hdr/default.nix
+++ b/pkgs/applications/graphics/luminance-hdr/default.nix
@@ -86,6 +86,5 @@ stdenv.mkDerivation rec {
     description = "Complete open source solution for HDR photography";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = [ maintainers.hrdinka ];
   };
 }
diff --git a/pkgs/applications/networking/irc/communi/default.nix b/pkgs/applications/networking/irc/communi/default.nix
index 45e1ea74e4b0..a3b067be3f69 100644
--- a/pkgs/applications/networking/irc/communi/default.nix
+++ b/pkgs/applications/networking/irc/communi/default.nix
@@ -79,7 +79,6 @@ stdenv.mkDerivation {
     mainProgram = "communi";
     homepage = "https://github.com/communi/communi-desktop";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ hrdinka ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index ebd32c7f8b0a..955594eeaf0d 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -95,7 +95,6 @@ in
       homepage = "https://github.com/CyberShadow/znc-clientbuffer";
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
-        hrdinka
         szlend
         cybershadow
       ];
@@ -198,7 +197,6 @@ in
       description = "Advanced playback module for ZNC";
       homepage = "https://github.com/jpnurmi/znc-playback";
       license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ hrdinka ];
     };
   };
 
diff --git a/pkgs/by-name/at/attract-mode/package.nix b/pkgs/by-name/at/attract-mode/package.nix
index 7e67e3fedee2..4a5cbbcd09f9 100644
--- a/pkgs/by-name/at/attract-mode/package.nix
+++ b/pkgs/by-name/at/attract-mode/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation {
     description = "Frontend for arcade cabinets and media PCs";
     homepage = "http://attractmode.org";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.hrdinka ];
     platforms = lib.platforms.unix;
     mainProgram = "attract";
   };
diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 2bf5dd4392c5..95f5f51dfcaf 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -105,7 +105,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/Backblaze/B2_Command_Line_Tool";
     changelog = "https://github.com/Backblaze/B2_Command_Line_Tool/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ hrdinka ];
     mainProgram = "backblaze-b2";
   };
 }
diff --git a/pkgs/by-name/cd/cdi2iso/package.nix b/pkgs/by-name/cd/cdi2iso/package.nix
index 3cf014ad311d..bdeb23b2ba57 100644
--- a/pkgs/by-name/cd/cdi2iso/package.nix
+++ b/pkgs/by-name/cd/cdi2iso/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     description = "Very simple utility for converting DiscJuggler images to the standard ISO-9660 format";
     homepage = "https://sourceforge.net/projects/cdi2iso.berlios";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ hrdinka ];
     platforms = platforms.all;
     mainProgram = "cdi2iso";
   };
diff --git a/pkgs/by-name/ep/ephemeralpg/package.nix b/pkgs/by-name/ep/ephemeralpg/package.nix
index 0bd24ea7e473..8b46e96cc273 100644
--- a/pkgs/by-name/ep/ephemeralpg/package.nix
+++ b/pkgs/by-name/ep/ephemeralpg/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "https://eradman.com/ephemeralpg/";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      hrdinka
       medv
     ];
   };
diff --git a/pkgs/by-name/ma/mapnik/package.nix b/pkgs/by-name/ma/mapnik/package.nix
index b6604b9a6c77..7a7e025388b2 100644
--- a/pkgs/by-name/ma/mapnik/package.nix
+++ b/pkgs/by-name/ma/mapnik/package.nix
@@ -128,7 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://mapnik.org";
     changelog = "https://github.com/mapnik/mapnik/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     maintainers = with lib.maintainers; [
-      hrdinka
       hummeltech
     ];
     teams = [ lib.teams.geospatial ];
diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
index 39d4926eef6e..9a7755a399f0 100644
--- a/pkgs/by-name/os/osm-gps-map/package.nix
+++ b/pkgs/by-name/os/osm-gps-map/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GTK widget for displaying OpenStreetMap tiles";
     homepage = "https://nzjrs.github.io/osm-gps-map";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ hrdinka ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index daddd2f377eb..fec0b683025d 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -160,7 +160,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pcsx2-qt";
     maintainers = with lib.maintainers; [
       _0david0mp
-      hrdinka
       govanify
       matteopacini
     ];
diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index 3e6fec64322c..702caa5e6578 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "qtpass";
     homepage = "https://qtpass.org";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.hrdinka ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/re/retrofe/package.nix b/pkgs/by-name/re/retrofe/package.nix
index d3ec51c5ca25..44792f40125f 100644
--- a/pkgs/by-name/re/retrofe/package.nix
+++ b/pkgs/by-name/re/retrofe/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation {
     description = "Frontend for arcade cabinets and media PCs";
     homepage = "http://retrofe.nl/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ hrdinka ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
index bc9e6ec00e6f..c455e5b8a6e0 100644
--- a/pkgs/by-name/wo/woff2/package.nix
+++ b/pkgs/by-name/wo/woff2/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
     description = "Webfont compression reference code";
     homepage = "https://github.com/google/woff2";
     license = licenses.mit;
-    maintainers = [ maintainers.hrdinka ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/libraries/libcommuni/default.nix b/pkgs/development/libraries/libcommuni/default.nix
index f85f66027f0d..fe9990f873d5 100644
--- a/pkgs/development/libraries/libcommuni/default.nix
+++ b/pkgs/development/libraries/libcommuni/default.nix
@@ -61,6 +61,5 @@ stdenv.mkDerivation rec {
     homepage = "https://communi.github.io";
     license = licenses.bsd3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ hrdinka ];
   };
 }
diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 7b376d7b4c4a..03b771d93671 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
     description = "Factory and registry pattern for Python classes";
     homepage = "https://class-registry.readthedocs.io/en/latest/";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      hrdinka
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
index 32920197ce27..d2b4f68661fe 100644
--- a/pkgs/servers/dns/nsd/default.nix
+++ b/pkgs/servers/dns/nsd/default.nix
@@ -85,6 +85,5 @@ stdenv.mkDerivation rec {
     description = "Authoritative only, high performance, simple and open source name server";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = [ maintainers.hrdinka ];
   };
 }
