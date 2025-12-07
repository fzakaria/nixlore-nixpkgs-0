From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.maintainers.perchun -> PerchunPak
Date: Sun, 07 Dec 2025 14:20:48 +0000
Message-ID: <468687.patch.3f8be5ef3331@nixpkgs.nixlore.dev>
In-Reply-To: <468687@nixpkgs.nixlore.dev>
References: <468687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468687/commits/3f8be5ef33314476529191012d862425118fb613
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be easier for people to ping me
---
 maintainers/maintainer-list.nix                           | 3 ++-
 .../vim/plugins/non-generated/nvim-dbee/default.nix       | 2 +-
 pkgs/by-name/ag/ags/package.nix                           | 2 +-
 pkgs/by-name/ap/appmenu-glib-translator/package.nix       | 2 +-
 pkgs/by-name/cl/cli-tips/package.nix                      | 2 +-
 pkgs/by-name/cr/cruft/package.nix                         | 2 +-
 pkgs/by-name/gh/gh-copilot/package.nix                    | 2 +-
 pkgs/by-name/gh/gh-skyline/package.nix                    | 2 +-
 pkgs/by-name/hy/hyprpanel/package.nix                     | 2 +-
 pkgs/by-name/rq/rquickshare/package.nix                   | 2 +-
 pkgs/by-name/sa/samira/package.nix                        | 2 +-
 pkgs/by-name/sp/spacevim/package.nix                      | 2 +-
 pkgs/development/libraries/astal/buildAstalModule.nix     | 2 +-
 pkgs/development/libraries/astal/source.nix               | 2 +-
 pkgs/development/python-modules/apykuma/default.nix       | 2 +-
 pkgs/development/python-modules/basedmypy/default.nix     | 2 +-
 pkgs/development/python-modules/basedtyping/default.nix   | 2 +-
 .../python-modules/eval-type-backport/default.nix         | 2 +-
 pkgs/development/python-modules/inject/default.nix        | 2 +-
 pkgs/development/python-modules/mcstatus/default.nix      | 2 +-
 .../python-modules/nixpkgs-plugin-update/default.nix      | 8 ++++----
 .../python-modules/nixpkgs-updaters-library/default.nix   | 2 +-
 pkgs/development/python-modules/nonbloat-db/default.nix   | 2 +-
 pkgs/tools/misc/bat-extras/modules/core.nix               | 2 +-
 24 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a0d181fcf078..db3f45c9dc51 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20221,11 +20221,12 @@
     name = "pentane";
     keys = [ { fingerprint = "4231 75F6 8360 68C8 2ACB AEDA 63F4 EC2F FE55 0874"; } ];
   };
-  perchun = {
+  PerchunPak = {
     name = "Perchun Pak";
     email = "nixpkgs@perchun.it";
     github = "PerchunPak";
     githubId = 68118654;
+    keys = [ { fingerprint = "BBB5 1142 959D 8549 A3D2  F6C5 313F 67D1 EAB7 70F9"; } ];
   };
   peret = {
     name = "Peter Retzlaff";
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
index 90f8aabb2a82..d7d193647686 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
@@ -65,6 +65,6 @@ vimUtils.buildVimPlugin {
     description = "Interactive database client for neovim";
     homepage = "https://github.com/kndndrj/nvim-dbee";
     changelog = "https://github.com/kndndrj/nvim-dbee/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
index 481bb38f4244..6ac4c9ed8e7a 100644
--- a/pkgs/by-name/ag/ags/package.nix
+++ b/pkgs/by-name/ag/ags/package.nix
@@ -105,9 +105,9 @@ buildGoModule rec {
     changelog = "https://github.com/Aylur/ags/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
+      PerchunPak
       foo-dogsquared
       johnrtitor
-      perchun
     ];
     mainProgram = "ags";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
index 310b3e5b5548..efb480c32452 100644
--- a/pkgs/by-name/ap/appmenu-glib-translator/package.nix
+++ b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for translating from DBusMenu to GMenuModel";
     homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/tree/${finalAttrs.version}/subprojects/appmenu-glib-translator";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
index 5283dd416d6f..03951f22319a 100644
--- a/pkgs/by-name/cl/cli-tips/package.nix
+++ b/pkgs/by-name/cl/cli-tips/package.nix
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/cli-stuff/cli-tips";
     license = lib.licenses.unlicense;
     platforms = with lib.platforms; linux ++ darwin ++ windows;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
     mainProgram = "cli-tips";
   };
 }
diff --git a/pkgs/by-name/cr/cruft/package.nix b/pkgs/by-name/cr/cruft/package.nix
index fb64c38e861b..e9e9395d1dca 100644
--- a/pkgs/by-name/cr/cruft/package.nix
+++ b/pkgs/by-name/cr/cruft/package.nix
@@ -65,6 +65,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/cruft/cruft";
     license = lib.licenses.mit;
     mainProgram = "cruft";
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/by-name/gh/gh-copilot/package.nix b/pkgs/by-name/gh/gh-copilot/package.nix
index 55b68840f5e4..c9c609233d65 100644
--- a/pkgs/by-name/gh/gh-copilot/package.nix
+++ b/pkgs/by-name/gh/gh-copilot/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/github/gh-copilot";
     license = lib.licenses.unfree;
     mainProgram = "gh-copilot";
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
     platforms = lib.attrNames systemToPlatform;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/gh/gh-skyline/package.nix b/pkgs/by-name/gh/gh-skyline/package.nix
index bfcc60c30d00..bf801f147529 100644
--- a/pkgs/by-name/gh/gh-skyline/package.nix
+++ b/pkgs/by-name/gh/gh-skyline/package.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
     description = "Generate a 3D model of your GitHub contribution history";
     homepage = "https://github.com/github/gh-skyline";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
     mainProgram = "gh-skyline";
   };
 }
diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
index af44655ae650..6e2ec524b221 100644
--- a/pkgs/by-name/hy/hyprpanel/package.nix
+++ b/pkgs/by-name/hy/hyprpanel/package.nix
@@ -121,7 +121,7 @@ ags.bundle {
     description = "Bar/Panel for Hyprland with extensive customizability";
     homepage = "https://github.com/Jas-SinghFSU/HyprPanel";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
     mainProgram = "hyprpanel";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 975016cf7a14..27e1afea57ec 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -92,7 +92,7 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl3Plus;
     mainProgram = "rquickshare";
     maintainers = with lib.maintainers; [
-      perchun
+      PerchunPak
       luftmensch-luftmensch
       sarunint
     ];
diff --git a/pkgs/by-name/sa/samira/package.nix b/pkgs/by-name/sa/samira/package.nix
index c9c1e7a63ebe..36fa1e194556 100644
--- a/pkgs/by-name/sa/samira/package.nix
+++ b/pkgs/by-name/sa/samira/package.nix
@@ -83,6 +83,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # the libsteam_api.so supports only x86_64-linux
     platforms = [ "x86_64-linux" ];
     mainProgram = "samira";
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 })
diff --git a/pkgs/by-name/sp/spacevim/package.nix b/pkgs/by-name/sp/spacevim/package.nix
index 104e30e50d1c..94935f624fff 100644
--- a/pkgs/by-name/sp/spacevim/package.nix
+++ b/pkgs/by-name/sp/spacevim/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://spacevim.org/";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.perchun ];
+    maintainers = [ lib.maintainers.PerchunPak ];
     platforms = lib.platforms.all;
     mainProgram = "spacevim";
   };
diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index ff945e9d3d9f..5d81786729bc 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -65,7 +65,7 @@ let
         meta = {
           homepage = "https://aylur.github.io/astal/guide/libraries/${website-path}";
           license = lib.licenses.lgpl21;
-          maintainers = with lib.maintainers; [ perchun ];
+          maintainers = with lib.maintainers; [ PerchunPak ];
           platforms = [
             "aarch64-linux"
             "x86_64-linux"
diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index c3d56406f597..ecd718b786a5 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -24,7 +24,7 @@ originalDrv.overrideAttrs (
         `astal` namespace. This package is just a `fetchFromGitHub`, which is
         reused between all subpackages.
       '';
-      maintainers = with lib.maintainers; [ perchun ];
+      maintainers = with lib.maintainers; [ PerchunPak ];
       platforms = lib.platforms.linux;
     };
 
diff --git a/pkgs/development/python-modules/apykuma/default.nix b/pkgs/development/python-modules/apykuma/default.nix
index bf1e35f08dcb..e6222c640d42 100644
--- a/pkgs/development/python-modules/apykuma/default.nix
+++ b/pkgs/development/python-modules/apykuma/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PerchunPak/apykuma";
     changelog = "https://github.com/PerchunPak/apykuma/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/development/python-modules/basedmypy/default.nix b/pkgs/development/python-modules/basedmypy/default.nix
index f71c4c195fc8..8b014288cd0b 100644
--- a/pkgs/development/python-modules/basedmypy/default.nix
+++ b/pkgs/development/python-modules/basedmypy/default.nix
@@ -140,6 +140,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/KotlinIsland/basedmypy/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "mypy";
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/development/python-modules/basedtyping/default.nix b/pkgs/development/python-modules/basedtyping/default.nix
index 63f3359ada54..8309ac503752 100644
--- a/pkgs/development/python-modules/basedtyping/default.nix
+++ b/pkgs/development/python-modules/basedtyping/default.nix
@@ -54,6 +54,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/KotlinIsland/basedtyping";
     changelog = "https://github.com/KotlinIsland/basedtyping/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/development/python-modules/eval-type-backport/default.nix b/pkgs/development/python-modules/eval-type-backport/default.nix
index 8c952c2867bc..ab36c93c7773 100644
--- a/pkgs/development/python-modules/eval-type-backport/default.nix
+++ b/pkgs/development/python-modules/eval-type-backport/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Like `typing._eval_type`, but lets older Python versions use newer typing features";
     homepage = "https://github.com/alexmojaki/eval_type_backport";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/development/python-modules/inject/default.nix b/pkgs/development/python-modules/inject/default.nix
index b3e56625b2c6..35c17612f972 100644
--- a/pkgs/development/python-modules/inject/default.nix
+++ b/pkgs/development/python-modules/inject/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ivankorobkov/python-inject";
     changelog = "https://github.com/ivankorobkov/python-inject/blob/${version}/CHANGES.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/development/python-modules/mcstatus/default.nix b/pkgs/development/python-modules/mcstatus/default.nix
index 40f7d8e83db9..494b7ba7c854 100644
--- a/pkgs/development/python-modules/mcstatus/default.nix
+++ b/pkgs/development/python-modules/mcstatus/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       fab
-      perchun
+      PerchunPak
     ];
     mainProgram = "mcstatus";
   };
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix b/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
index ddba0da26cbb..5e3a30b167bd 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
@@ -33,10 +33,10 @@ buildPythonPackage {
   meta = {
     description = "Library for updating plugin collections in Nixpkgs";
     license = lib.licenses.mit;
-    maintainers = [
-      lib.maintainers.teto
-      lib.maintainers.perchun
-      lib.maintainers.khaneliman
+    maintainers = with lib.maintainers; [
+      teto
+      PerchunPak
+      khaneliman
     ];
   };
 }
diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
index 661dd2d8721a..7a50c9ad91ad 100644
--- a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
+++ b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
@@ -76,6 +76,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PerchunPak/nixpkgs-updaters-library";
     changelog = "https://github.com/PerchunPak/nixpkgs-updaters-library/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/development/python-modules/nonbloat-db/default.nix b/pkgs/development/python-modules/nonbloat-db/default.nix
index b87e03a9604c..a7c7f42ad964 100644
--- a/pkgs/development/python-modules/nonbloat-db/default.nix
+++ b/pkgs/development/python-modules/nonbloat-db/default.nix
@@ -66,6 +66,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PerchunPak/nonbloat-db";
     changelog = "https://github.com/PerchunPak/nonbloat-db/blob/v${version}/CHANGES.md";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ perchun ];
+    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/tools/misc/bat-extras/modules/core.nix b/pkgs/tools/misc/bat-extras/modules/core.nix
index f145b666d21d..30de45679491 100644
--- a/pkgs/tools/misc/bat-extras/modules/core.nix
+++ b/pkgs/tools/misc/bat-extras/modules/core.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [
       bbigras
-      perchun
+      PerchunPak
     ];
     platforms = lib.platforms.all;
   };
