From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove normalcea
Date: Sat, 17 Jan 2026 06:49:12 +0000
Message-ID: <480930.patch.fbc062fd43f1@nixpkgs.nixlore.dev>
In-Reply-To: <480930@nixpkgs.nixlore.dev>
References: <480930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480930/commits/fbc062fd43f17bb60e0155d57f64e7e2f84d2847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 12 ------------
 .../manual-packages/elpaca/default.nix               |  1 -
 pkgs/by-name/ad/adw-gtk3/package.nix                 |  1 -
 pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix      |  2 +-
 pkgs/by-name/as/asahi-audio/package.nix              |  2 +-
 pkgs/by-name/as/asahi-fwextract/package.nix          |  2 +-
 pkgs/by-name/ba/bankstown-lv2/package.nix            |  1 -
 pkgs/by-name/ba/bazaar/package.nix                   |  1 -
 pkgs/by-name/c-/c-intro-and-ref/package.nix          |  1 -
 pkgs/by-name/du/duckstation/package.nix              |  1 -
 pkgs/by-name/em/embellish/package.nix                |  2 +-
 pkgs/by-name/ga/gaphor/package.nix                   |  2 +-
 pkgs/by-name/ha/haunt/package.nix                    |  2 +-
 pkgs/by-name/li/libglycin/package.nix                |  2 +-
 pkgs/by-name/li/libmaddy-markdown/package.nix        |  2 +-
 pkgs/by-name/li/libnick/package.nix                  |  2 +-
 pkgs/by-name/li/libxmlxx5/package.nix                |  2 +-
 pkgs/by-name/m1/m1n1/package.nix                     |  2 +-
 pkgs/by-name/nm/nmh/package.nix                      |  2 +-
 pkgs/by-name/pa/parabolic/package.nix                |  1 -
 pkgs/by-name/pe/perfect_dark/package.nix             |  1 -
 pkgs/by-name/pi/pipeline/package.nix                 |  1 -
 pkgs/by-name/po/pop-wallpapers/package.nix           |  1 -
 pkgs/by-name/ql/qlementine-icons/package.nix         |  2 +-
 pkgs/by-name/ql/qlementine/package.nix               |  2 +-
 pkgs/by-name/qt/qtappinstancemanager/package.nix     |  2 +-
 pkgs/by-name/ru/ruffle/package.nix                   |  1 -
 pkgs/by-name/sp/speakersafetyd/package.nix           |  1 -
 pkgs/by-name/tr/triforce-lv2/package.nix             |  1 -
 pkgs/by-name/vi/virglrenderer/package.nix            |  4 +---
 pkgs/by-name/y-/y-cruncher/package.nix               |  2 +-
 31 files changed, 17 insertions(+), 44 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef50ebc387ae..ca19eaf53a8c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19142,18 +19142,6 @@
     githubId = 3521180;
     name = "Tom Sydney Kerckhove";
   };
-  normalcea = {
-    name = "normalcea";
-    email = "normalc@posteo.net";
-    github = "normalcea";
-    githubId = 190049873;
-    keys = [
-      {
-        fingerprint = "6057 1155 7BA4 B922 66D6 2064 3DE3 BCB2 142A 8C71";
-      }
-    ];
-    matrix = "@normalcea:matrix.org";
-  };
   norpol = {
     name = "Syd Lightyear";
     email = "norpol+nixpkgs@exaple.org";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
index 6c7883418d78..10d1bf24f45b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
@@ -66,7 +66,6 @@ melpaBuild rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       abhisheksingh0x558
-      normalcea
     ];
   };
 }
diff --git a/pkgs/by-name/ad/adw-gtk3/package.nix b/pkgs/by-name/ad/adw-gtk3/package.nix
index 0f1c8ff30d4e..9f98e43f17a6 100644
--- a/pkgs/by-name/ad/adw-gtk3/package.nix
+++ b/pkgs/by-name/ad/adw-gtk3/package.nix
@@ -35,7 +35,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ciferkey
       Gliczy
-      normalcea
     ];
   };
 })
diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
index 416ce1b568f9..ba4df31df4ea 100644
--- a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
@@ -35,7 +35,7 @@ let
       homepage = "https://github.com/AsahiLinux/alsa-ucm-conf-asahi";
       changelog = "https://github.com/AsahiLinux/alsa-ucm-conf-asahi/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [ normalcea ];
+      maintainers = [ ];
       platforms = [ "aarch64-linux" ];
     };
   });
diff --git a/pkgs/by-name/as/asahi-audio/package.nix b/pkgs/by-name/as/asahi-audio/package.nix
index 88b923dba3b1..edfe3364b1ba 100644
--- a/pkgs/by-name/as/asahi-audio/package.nix
+++ b/pkgs/by-name/as/asahi-audio/package.nix
@@ -72,7 +72,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AsahiLinux/asahi-audio";
     changelog = "https://github.com/AsahiLinux/asahi-audio/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     platforms = [ "aarch64-linux" ];
   };
 })
diff --git a/pkgs/by-name/as/asahi-fwextract/package.nix b/pkgs/by-name/as/asahi-fwextract/package.nix
index 0db932bcaf0c..9276c5e12684 100644
--- a/pkgs/by-name/as/asahi-fwextract/package.nix
+++ b/pkgs/by-name/as/asahi-fwextract/package.nix
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Asahi firmware extraction script";
     homepage = "https://github.com/AsahiLinux/asahi-installer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     mainProgram = "asahi-fwextract";
     platforms = [ "aarch64-linux" ];
   };
diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
index d3b86fd70a30..91326d39e635 100644
--- a/pkgs/by-name/ba/bankstown-lv2/package.nix
+++ b/pkgs/by-name/ba/bankstown-lv2/package.nix
@@ -41,7 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Lightweight psychoacoustic bass enhancement plugin";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      normalcea
       yuka
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index e54eee945a52..71b9319d7844 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       dtomvan
-      normalcea
     ];
     mainProgram = "bazaar";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
index 184bf3caa5c4..a0ecd2f9fb8a 100644
--- a/pkgs/by-name/c-/c-intro-and-ref/package.nix
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/c-intro-and-ref/";
     license = lib.licenses.fdl13Plus;
     maintainers = with lib.maintainers; [
-      normalcea
       rc-zb
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index 78bcb84cbf50..0944f6591a3b 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -52,7 +52,6 @@ let
     homepage = "https://duckstation.org";
     license = lib.licenses.cc-by-nc-nd-40;
     maintainers = with lib.maintainers; [
-      normalcea
       matteopacini
     ];
   };
diff --git a/pkgs/by-name/em/embellish/package.nix b/pkgs/by-name/em/embellish/package.nix
index 6911f0fb0595..127a7613f9d0 100644
--- a/pkgs/by-name/em/embellish/package.nix
+++ b/pkgs/by-name/em/embellish/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/getnf/embellish";
     changelog = "https://github.com/getnf/embellish/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     mainProgram = "io.github.getnf.embellish";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
index 22db18b93e29..3c3ddf4afd66 100644
--- a/pkgs/by-name/ga/gaphor/package.nix
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -137,7 +137,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://gaphor.org/";
     changelog = "https://github.com/gaphor/gaphor/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     teams = [ lib.teams.gnome-circle ];
     mainProgram = "gaphor";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
index 01a956b279c1..65b745a957e8 100644
--- a/pkgs/by-name/ha/haunt/package.nix
+++ b/pkgs/by-name/ha/haunt/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       to do things that aren't provided out-of-the-box.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     inherit (guile.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 324c6ff988d2..ff497becdea5 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
       mpl20 # or
       lgpl21Plus
     ];
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
     pkgConfigModules = [
diff --git a/pkgs/by-name/li/libmaddy-markdown/package.nix b/pkgs/by-name/li/libmaddy-markdown/package.nix
index 621c7d857094..c218f2392eda 100644
--- a/pkgs/by-name/li/libmaddy-markdown/package.nix
+++ b/pkgs/by-name/li/libmaddy-markdown/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C++ Markdown to HTML header-only parser library";
     homepage = "https://github.com/progsource/maddy";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.normalcea ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
index f583c3fc9b86..96aebceb55ef 100644
--- a/pkgs/by-name/li/libnick/package.nix
+++ b/pkgs/by-name/li/libnick/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform development base for native Nickvision applications";
     homepage = "https://github.com/NickvisionApps/libnick";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.normalcea ];
+    maintainers = [ ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     pkgConfigModules = [ "libnick" ];
   };
diff --git a/pkgs/by-name/li/libxmlxx5/package.nix b/pkgs/by-name/li/libxmlxx5/package.nix
index dbc2533f802c..980f534ce75c 100644
--- a/pkgs/by-name/li/libxmlxx5/package.nix
+++ b/pkgs/by-name/li/libxmlxx5/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "C++ wrapper for the libxml2 XML parser library";
     homepage = "https://libxmlplusplus.sourceforge.net/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = [ lib.maintainers.normalcea ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index a0d89aec4ea6..0e2d9009da07 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
       asl20
     ];
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     platforms = lib.platforms.aarch64;
   };
 })
diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index 4b92436f02d7..49c9f935a20f 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       claws-mail's mail folders.  Most other mail clients have migrated to
       maildir.
     '';
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
   };
 
 })
diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
index 254c884f0d88..eab8c6ab9392 100644
--- a/pkgs/by-name/pa/parabolic/package.nix
+++ b/pkgs/by-name/pa/parabolic/package.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NickvisionApps/Parabolic";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      normalcea
       getchoo
     ];
     mainProgram = "org.nickvision.tubeconverter";
diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index c37418334bb3..5fb2a595f136 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -130,7 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       PaulGrandperrin
-      normalcea
       sigmasquadron
     ];
     mainProgram = "io.github.fgsfdsfgs.perfect_dark";
diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index 53e4c5898a60..9141227d681e 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       chuangzhu
-      normalcea
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
index 350d569f99dc..4595f981222c 100644
--- a/pkgs/by-name/po/pop-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-wallpapers/package.nix
@@ -85,7 +85,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       publicDomain
     ];
     maintainers = with lib.maintainers; [
-      normalcea
       pandapip1
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/ql/qlementine-icons/package.nix b/pkgs/by-name/ql/qlementine-icons/package.nix
index 582b494787bd..9839f9c3bdc7 100644
--- a/pkgs/by-name/ql/qlementine-icons/package.nix
+++ b/pkgs/by-name/ql/qlementine-icons/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/oclero/qlementine-icons";
     changelog = "https://github.com/oclero/qlementine-icons/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ql/qlementine/package.nix b/pkgs/by-name/ql/qlementine/package.nix
index 16dc46ee4c15..683162e95beb 100644
--- a/pkgs/by-name/ql/qlementine/package.nix
+++ b/pkgs/by-name/ql/qlementine/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://oclero.github.io/qlementine/";
     changelog = "https://github.com/oclero/qlementine/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/qt/qtappinstancemanager/package.nix b/pkgs/by-name/qt/qtappinstancemanager/package.nix
index 050d1345602f..ce0dc211c62c 100644
--- a/pkgs/by-name/qt/qtappinstancemanager/package.nix
+++ b/pkgs/by-name/qt/qtappinstancemanager/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/oclero/qtappinstancemanager";
     changelog = "https://github.com/oclero/qtappinstancemanager/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     mainProgram = "qtappinstancemanager";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 6de2426703e0..69737b07249a 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -150,7 +150,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/ruffle-rs/ruffle/releases/tag/${lib.strings.removePrefix "0.2.0-" finalAttrs.version}";
     maintainers = [
       lib.maintainers.jchw
-      lib.maintainers.normalcea
     ];
     mainProgram = "ruffle";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index bd845006d12c..eab22ba075df 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -65,7 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "speakersafetyd";
     homepage = "https://github.com/AsahiLinux/speakersafetyd";
     maintainers = with lib.maintainers; [
-      normalcea
       flokli
       yuka
     ];
diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index e52a62ef43c5..c3c8f3da2bc6 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -52,7 +52,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      normalcea
       yuka
     ];
     platforms = [ "aarch64-linux" ];
diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index 6b63b76552e8..d66545cf1488 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -82,9 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Virtual 3D GPU for use inside QEMU virtual machines";
     homepage = "https://docs.mesa3d.org/drivers/virgl";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      normalcea
-    ];
+    maintainers = [ ];
     mainProgram = "virgl_test_server";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 15bc83601618..57e4d45c8140 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -66,7 +66,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       bsd3 # Intel Cilk Run-Time Library
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [ normalcea ];
+    maintainers = [ ];
     mainProgram = "y-cruncher";
     platforms = lib.platforms.linux;
   };
