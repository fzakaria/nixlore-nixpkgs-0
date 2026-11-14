From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update handle and email
Date: Sat, 14 Nov 2026 20:32:39 +0000
Message-ID: <588336.patch.6d214f93ff80@nixpkgs.nixlore.dev>
In-Reply-To: <588336@nixpkgs.nixlore.dev>
References: <588336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588336/commits/6d214f93ff80609f255ef25c4be2700c8c609006
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 nixos/modules/services/home-automation/esphome.nix   |  2 +-
 nixos/modules/services/web-apps/dawarich.nix         |  2 +-
 nixos/tests/engelsystem.nix                          |  2 +-
 nixos/tests/esphome.nix                              |  2 +-
 nixos/tests/systemd-credentials-tpm2.nix             |  2 +-
 pkgs/by-name/al/alembic/package.nix                  |  2 +-
 pkgs/by-name/cc/cctag/package.nix                    |  2 +-
 pkgs/by-name/co/coin-utils/package.nix               |  2 +-
 pkgs/by-name/cu/curlMinimal/package.nix              |  2 +-
 pkgs/by-name/da/dawarich/package.nix                 |  2 +-
 pkgs/by-name/en/engelsystem/package.nix              |  2 +-
 pkgs/by-name/es/esphome-device-builder/package.nix   |  2 +-
 pkgs/by-name/es/esphome/package.nix                  |  2 +-
 pkgs/by-name/fl/flann/package.nix                    |  2 +-
 pkgs/by-name/fr/fribidi/package.nix                  |  2 +-
 pkgs/by-name/gd/gdtoolkit_3/package.nix              |  2 +-
 pkgs/by-name/ge/geogram/package.nix                  |  2 +-
 pkgs/by-name/ho/hotspot/package.nix                  |  2 +-
 pkgs/by-name/kd/kddockwidgets/package.nix            |  2 +-
 pkgs/by-name/kl/klipper-estimator/package.nix        |  2 +-
 pkgs/by-name/li/libcamera/package.nix                |  2 +-
 pkgs/by-name/li/libmeshb/package.nix                 |  2 +-
 pkgs/by-name/li/libnice/package.nix                  |  2 +-
 pkgs/by-name/li/libpkg-config/package.nix            |  2 +-
 pkgs/by-name/na/nanovna-saver/package.nix            |  2 +-
 pkgs/by-name/no/noaa-apt/package.nix                 |  2 +-
 pkgs/by-name/nz/nzbhydra2/package.nix                |  2 +-
 pkgs/by-name/on/onetbb/package.nix                   |  2 +-
 pkgs/by-name/or/orc/package.nix                      |  2 +-
 pkgs/by-name/po/pocket-id/package.nix                |  2 +-
 pkgs/by-name/pr/prusa-slicer/package.nix             |  2 +-
 pkgs/by-name/qu/qui/package.nix                      |  2 +-
 pkgs/by-name/rp/rply/package.nix                     |  2 +-
 pkgs/by-name/rt/rtmpdump/package.nix                 |  2 +-
 pkgs/by-name/su/super-slicer/package.nix             |  2 +-
 pkgs/by-name/ti/tinyalsa/package.nix                 |  2 +-
 pkgs/development/libraries/gstreamer/bad/default.nix |  2 +-
 .../development/libraries/gstreamer/base/default.nix |  2 +-
 .../development/libraries/gstreamer/core/default.nix |  2 +-
 .../libraries/gstreamer/devtools/default.nix         |  2 +-
 pkgs/development/libraries/gstreamer/ges/default.nix |  2 +-
 .../development/libraries/gstreamer/good/default.nix |  2 +-
 .../libraries/gstreamer/libav/default.nix            |  2 +-
 pkgs/development/libraries/gstreamer/rs/default.nix  |  2 +-
 .../development/libraries/gstreamer/ugly/default.nix |  2 +-
 .../python-modules/gst-python/default.nix            |  2 +-
 47 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 409fddccce10..a573d1f8d037 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -471,6 +471,12 @@
     githubId = 1339417;
     name = "Alexander Ratajczak";
   };
+  AAAAAASomeThingsFailToEvaluate = {
+    email = "git@miglix.eu";
+    github = "hesiod";
+    githubId = 3159881;
+    name = "Franziska Nord";
+  };
   aacebedo = {
     email = "alexandre@acebedo.fr";
     github = "aacebedo";
@@ -30075,12 +30081,6 @@
     githubId = 1280118;
     name = "Tomislav Markovski";
   };
-  tmarkus = {
-    email = "tobias@markus-regensburg.de";
-    github = "hesiod";
-    githubId = 3159881;
-    name = "Tobias Markus";
-  };
   tmountain = {
     email = "tinymountain@gmail.com";
     github = "tmountain";
diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
index 12d5aad46d3b..e16281cb8626 100644
--- a/nixos/modules/services/home-automation/esphome.nix
+++ b/nixos/modules/services/home-automation/esphome.nix
@@ -45,7 +45,7 @@ in
 {
   meta.maintainers = with maintainers; [
     oddlama
-    tmarkus
+    AAAAAASomeThingsFailToEvaluate
   ];
 
   options.services.esphome = {
diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index 394d41607c9e..e1fba3eb69dc 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -708,7 +708,7 @@ in
 
   meta.maintainers = with lib.maintainers; [
     diogotcorreia
-    tmarkus
+    AAAAAASomeThingsFailToEvaluate
   ];
 
 }
diff --git a/nixos/tests/engelsystem.nix b/nixos/tests/engelsystem.nix
index 0c8a236fa6e6..a3d90be75448 100644
--- a/nixos/tests/engelsystem.nix
+++ b/nixos/tests/engelsystem.nix
@@ -4,7 +4,7 @@
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       talyz
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 
diff --git a/nixos/tests/esphome.nix b/nixos/tests/esphome.nix
index ede69a24b583..e3ff4140fa51 100644
--- a/nixos/tests/esphome.nix
+++ b/nixos/tests/esphome.nix
@@ -9,7 +9,7 @@ in
   name = "esphome";
   meta.maintainers = with lib.maintainers; [
     oddlama
-    tmarkus
+    AAAAAASomeThingsFailToEvaluate
   ];
 
   nodes = {
diff --git a/nixos/tests/systemd-credentials-tpm2.nix b/nixos/tests/systemd-credentials-tpm2.nix
index b01e3a0850d9..573ad5312e21 100644
--- a/nixos/tests/systemd-credentials-tpm2.nix
+++ b/nixos/tests/systemd-credentials-tpm2.nix
@@ -3,7 +3,7 @@
   name = "systemd-credentials-tpm2";
 
   meta = {
-    maintainers = with pkgs.lib.maintainers; [ tmarkus ];
+    maintainers = with pkgs.lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 
   nodes.machine =
diff --git a/pkgs/by-name/al/alembic/package.nix b/pkgs/by-name/al/alembic/package.nix
index a99d19482487..c4485cac32a7 100644
--- a/pkgs/by-name/al/alembic/package.nix
+++ b/pkgs/by-name/al/alembic/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       guibou
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 })
diff --git a/pkgs/by-name/cc/cctag/package.nix b/pkgs/by-name/cc/cctag/package.nix
index 7d7d90e49fef..ba217ac64d84 100644
--- a/pkgs/by-name/cc/cctag/package.nix
+++ b/pkgs/by-name/cc/cctag/package.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/alicevision/CCTag";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/co/coin-utils/package.nix b/pkgs/by-name/co/coin-utils/package.nix
index 9dc46b2da028..0b086215f1bf 100644
--- a/pkgs/by-name/co/coin-utils/package.nix
+++ b/pkgs/by-name/co/coin-utils/package.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.epl20;
     homepage = "https://github.com/coin-or/CoinUtils";
     description = "Collection of classes and helper functions that are generally useful to multiple COIN-OR projects";
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 91434b605df3..f0218f5b2f3f 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -316,7 +316,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.curl;
     maintainers = with lib.maintainers; [
       Scrumplex
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     teams = [ lib.teams.security-review ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index cbd8b883d911..74d341e3b51b 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -173,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       diogotcorreia
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/en/engelsystem/package.nix b/pkgs/by-name/en/engelsystem/package.nix
index b9b7547e8265..67b1e9bb5f2d 100644
--- a/pkgs/by-name/en/engelsystem/package.nix
+++ b/pkgs/by-name/en/engelsystem/package.nix
@@ -66,7 +66,7 @@ php.buildComposerProject2 (finalAttrs: {
     homepage = "https://engelsystem.de";
     license = lib.licenses.gpl2Only;
     mainProgram = "migrate";
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 2b7ee7a5dbac..40c3029c1540 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -17,7 +17,7 @@ let
     homepage = "https://esphome.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
       karlbeecken
     ];
     mainProgram = "esphome-device-builder";
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 20aeaf843a53..8085bf4c7507 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -219,7 +219,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       picnoir
       thanegill
       karlbeecken
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     mainProgram = "esphome";
   };
diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index 01ab2f8311f5..c778802f06f9 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     pkgConfigModules = [ "flann" ];
     description = "Fast approximate nearest neighbor searches in high dimensional spaces";
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index 1a5422fa43d8..6756161b90d9 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "fribidi" ];
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
   };
 })
diff --git a/pkgs/by-name/gd/gdtoolkit_3/package.nix b/pkgs/by-name/gd/gdtoolkit_3/package.nix
index 902d75083fca..fb5c682fe758 100644
--- a/pkgs/by-name/gd/gdtoolkit_3/package.nix
+++ b/pkgs/by-name/gd/gdtoolkit_3/package.nix
@@ -80,7 +80,7 @@ python.pkgs.buildPythonApplication rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       shiryel
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 }
diff --git a/pkgs/by-name/ge/geogram/package.nix b/pkgs/by-name/ge/geogram/package.nix
index 4f61552ea6cb..34df08e20085 100644
--- a/pkgs/by-name/ge/geogram/package.nix
+++ b/pkgs/by-name/ge/geogram/package.nix
@@ -104,6 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
       "riscv64-linux"
     ];
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/ho/hotspot/package.nix b/pkgs/by-name/ho/hotspot/package.nix
index 8922bea5524b..6f1a837de986 100644
--- a/pkgs/by-name/ho/hotspot/package.nix
+++ b/pkgs/by-name/ho/hotspot/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       nh2
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 })
diff --git a/pkgs/by-name/kd/kddockwidgets/package.nix b/pkgs/by-name/kd/kddockwidgets/package.nix
index f9a09b5c018b..b8d49365324c 100644
--- a/pkgs/by-name/kd/kddockwidgets/package.nix
+++ b/pkgs/by-name/kd/kddockwidgets/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       sledgehammervampire
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 })
diff --git a/pkgs/by-name/kl/klipper-estimator/package.nix b/pkgs/by-name/kl/klipper-estimator/package.nix
index a30a8da70832..b8ec69c8d97d 100644
--- a/pkgs/by-name/kl/klipper-estimator/package.nix
+++ b/pkgs/by-name/kl/klipper-estimator/package.nix
@@ -45,6 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/Annex-Engineering/klipper_estimator/releases/tag/v${finalAttrs.version}";
     mainProgram = "klipper_estimator";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index 1e69ddebef3d..fcb7280a45e4 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -187,7 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       citadelcore
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     platforms = lib.platforms.linux;
     badPlatforms = [
diff --git a/pkgs/by-name/li/libmeshb/package.nix b/pkgs/by-name/li/libmeshb/package.nix
index c69f5c285db1..71280455c50a 100644
--- a/pkgs/by-name/li/libmeshb/package.nix
+++ b/pkgs/by-name/li/libmeshb/package.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/LoicMarechal/libMeshb";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 3bb3672769a2..8a162fcbeb4f 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -131,6 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21
       mpl11
     ];
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/li/libpkg-config/package.nix b/pkgs/by-name/li/libpkg-config/package.nix
index 682174835d81..99bb26738c3c 100644
--- a/pkgs/by-name/li/libpkg-config/package.nix
+++ b/pkgs/by-name/li/libpkg-config/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://build2.org/";
     downloadPage = "https://github.com/build2/libpkg-config";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/na/nanovna-saver/package.nix b/pkgs/by-name/na/nanovna-saver/package.nix
index 9bf864ff5b83..7c9950d9b45a 100644
--- a/pkgs/by-name/na/nanovna-saver/package.nix
+++ b/pkgs/by-name/na/nanovna-saver/package.nix
@@ -76,7 +76,7 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       zaninime
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 }
diff --git a/pkgs/by-name/no/noaa-apt/package.nix b/pkgs/by-name/no/noaa-apt/package.nix
index 6ac28f9f5b64..46dddf567a4a 100644
--- a/pkgs/by-name/no/noaa-apt/package.nix
+++ b/pkgs/by-name/no/noaa-apt/package.nix
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://noaa-apt.mbernardi.com.ar/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     platforms = lib.platforms.all;
     changelog = "https://github.com/martinber/noaa-apt/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index 3cf3990db40d..c56c17d91d4d 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -134,7 +134,7 @@ maven.buildMavenPackage {
     changelog = "https://github.com/theotherp/nzbhydra2/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     platforms = lib.platforms.linux;
     mainProgram = "nzbhydra2";
diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index 8f8f8359e6bc..6f688a807f97 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       silvanshade
       thoughtpolice
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
   };
 })
diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 12f3974d486d..9cd3a3cabdf3 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -95,6 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gstreamer" finalAttrs.version;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 2e8ba9866c3d..8464d551e074 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -108,7 +108,7 @@ buildGo127Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       gepbird
       marcusramberg
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
       ymstnt
       esch
     ];
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 6d89cbd8016e..d7b8c1016ef2 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -292,7 +292,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       tweber
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
       fliegendewurst
     ];
     mainDarwinApp = "PrusaSlicer.app";
diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 01a55fbcd74f..f09e69b7e96a 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -111,7 +111,7 @@ buildGo127Module (finalAttrs: {
     changelog = "https://github.com/autobrr/qui/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       pta2002
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     mainProgram = "qui";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/rp/rply/package.nix b/pkgs/by-name/rp/rply/package.nix
index fee08600a330..ae6f6ca721ab 100644
--- a/pkgs/by-name/rp/rply/package.nix
+++ b/pkgs/by-name/rp/rply/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/diegonehab/rply";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index f09b5c92387f..12590109a1fd 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -90,6 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "rtmpdump";
     pkgConfigModules = [ "librtmp" ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/by-name/su/super-slicer/package.nix b/pkgs/by-name/su/super-slicer/package.nix
index 5130dabe53fa..916c95561ec1 100644
--- a/pkgs/by-name/su/super-slicer/package.nix
+++ b/pkgs/by-name/su/super-slicer/package.nix
@@ -135,7 +135,7 @@ let
         license = lib.licenses.agpl3Plus;
         maintainers = with lib.maintainers; [
           cab404
-          tmarkus
+          AAAAAASomeThingsFailToEvaluate
         ];
         mainProgram = "superslicer";
       };
diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index cad209986b4b..e904df92458d 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tiny library to interface with ALSA in the Linux kernel";
     license = lib.licenses.mit;
     pkgConfigModules = [ "tinyalsa" ];
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     platforms = with lib.platforms; linux;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 6fea3b8628ff..e32271792aa2 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -442,7 +442,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 3456697ddb4f..356442d62565 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -239,7 +239,7 @@ stdenv.mkDerivation (finalAttrs: {
       ++ lib.optional (enableGl && enableX11) "gl-x11"
     );
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index f5f670e28290..b5eef4373452 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      tmarkus
+      AAAAAASomeThingsFailToEvaluate
     ];
     identifiers.cpeParts = finalAttrs.passthru.gstreamerCpeParts finalAttrs.version;
   };
diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
index e284077364e8..e1859e586ae6 100644
--- a/pkgs/development/libraries/gstreamer/devtools/default.nix
+++ b/pkgs/development/libraries/gstreamer/devtools/default.nix
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gstreamer.freedesktop.org";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index 5b1d7eafd17d..81f6a0386be1 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gstreamer.freedesktop.org";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index d8f79ddb64b6..3355f56bde50 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -307,7 +307,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
index 163101d8fb97..ec64a8646acd 100644
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/libav/default.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gstreamer.freedesktop.org";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index d67acf4416cb..9beb6afa85d0 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -361,7 +361,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Plus
     ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
     pkgConfigModules = pkgConfigNames;
   };
 })
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index c14a47f953b1..d31ee06b3440 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -126,6 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 })
diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index af6a9347b0e3..b981d8cb677f 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -102,6 +102,6 @@ buildPythonPackage rec {
     homepage = "https://gstreamer.freedesktop.org";
     description = "Python bindings for GStreamer";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ tmarkus ];
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
   };
 }
