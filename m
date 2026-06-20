From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove midchildan
Date: Sat, 20 Jun 2026 20:32:22 +0000
Message-ID: <533728.patch.b3237a7090f2@nixpkgs.nixlore.dev>
In-Reply-To: <533728@nixpkgs.nixlore.dev>
References: <533728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533728/commits/b3237a7090f2c72fc85a131f52c10cead0a2c093
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 8 --------
 nixos/modules/services/video/epgstation/default.nix | 2 --
 nixos/tests/noto-fonts.nix                          | 1 -
 nixos/tests/trafficserver.nix                       | 3 ---
 pkgs/by-name/ar/arc_unpacker/package.nix            | 2 +-
 pkgs/by-name/ar/aribb25/package.nix                 | 2 +-
 pkgs/by-name/cj/cjose/package.nix                   | 2 +-
 pkgs/by-name/ep/epgstation/package.nix              | 2 +-
 pkgs/by-name/in/intel-media-sdk/package.nix         | 1 -
 pkgs/by-name/ma/macfuse-stubs/package.nix           | 2 +-
 pkgs/by-name/ma/mackerel-agent/package.nix          | 2 +-
 pkgs/by-name/mi/mirakurun/package.nix               | 2 +-
 pkgs/by-name/ny/nyancat/package.nix                 | 2 +-
 pkgs/by-name/on/onscripter/package.nix              | 2 +-
 pkgs/by-name/po/powerline-symbols/package.nix       | 2 +-
 pkgs/by-name/sd/sd-local/package.nix                | 2 +-
 pkgs/by-name/ti/tilix/package.nix                   | 1 -
 pkgs/by-name/tr/trafficserver/package.nix           | 2 +-
 pkgs/tools/inputmethods/skk/skk-dicts/default.nix   | 1 -
 19 files changed, 12 insertions(+), 29 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b887d7d83a8..b9c49916e70c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18026,14 +18026,6 @@
     githubId = 837312;
     name = "Michael Mercier";
   };
-  midchildan = {
-    email = "git@midchildan.org";
-    matrix = "@midchildan:matrix.org";
-    github = "midchildan";
-    githubId = 7343721;
-    name = "midchildan";
-    keys = [ { fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83"; } ];
-  };
   midischwarz12 = {
     email = "midischwarz@proton.me";
     github = "midischwarz12";
diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
index 854922bae6d7..235420f513dc 100644
--- a/nixos/modules/services/video/epgstation/default.nix
+++ b/nixos/modules/services/video/epgstation/default.nix
@@ -104,8 +104,6 @@ let
     ) instruction;
 in
 {
-  meta.maintainers = with lib.maintainers; [ midchildan ];
-
   imports = [
     (deprecateTopLevelOption [ "port" ])
     (deprecateTopLevelOption [ "socketioPort" ])
diff --git a/nixos/tests/noto-fonts.nix b/nixos/tests/noto-fonts.nix
index 719ea9f33eac..eb2e0756a40e 100644
--- a/nixos/tests/noto-fonts.nix
+++ b/nixos/tests/noto-fonts.nix
@@ -3,7 +3,6 @@
   name = "noto-fonts";
   meta.maintainers = with lib.maintainers; [
     nickcao
-    midchildan
   ];
 
   nodes.machine =
diff --git a/nixos/tests/trafficserver.nix b/nixos/tests/trafficserver.nix
index e8a6fdb1f8fb..22baa7063487 100644
--- a/nixos/tests/trafficserver.nix
+++ b/nixos/tests/trafficserver.nix
@@ -22,9 +22,6 @@
 { pkgs, ... }:
 {
   name = "trafficserver";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ midchildan ];
-  };
 
   nodes = {
     ats =
diff --git a/pkgs/by-name/ar/arc_unpacker/package.nix b/pkgs/by-name/ar/arc_unpacker/package.nix
index 302c9a9fd32f..927d7c9aa2c4 100644
--- a/pkgs/by-name/ar/arc_unpacker/package.nix
+++ b/pkgs/by-name/ar/arc_unpacker/package.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation {
     description = "Tool to extract files from visual novel archives";
     homepage = "https://github.com/vn-tools/arc_unpacker";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "arc_unpacker";
   };
diff --git a/pkgs/by-name/ar/aribb25/package.nix b/pkgs/by-name/ar/aribb25/package.nix
index 1ed554b00be6..462a42cb3d1d 100644
--- a/pkgs/by-name/ar/aribb25/package.nix
+++ b/pkgs/by-name/ar/aribb25/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
     description = "Sample implementation of the ARIB STD-B25 standard";
     homepage = "https://code.videolan.org/videolan/aribb25";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     mainProgram = "b25";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/cj/cjose/package.nix b/pkgs/by-name/cj/cjose/package.nix
index 59ceae11a2de..fc8ef87c37ae 100644
--- a/pkgs/by-name/cj/cjose/package.nix
+++ b/pkgs/by-name/cj/cjose/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/zmartzone/cjose/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "C library for Javascript Object Signing and Encryption. This is a maintained fork of the original project";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ep/epgstation/package.nix b/pkgs/by-name/ep/epgstation/package.nix
index 907203c56ff7..d500ff65da57 100644
--- a/pkgs/by-name/ep/epgstation/package.nix
+++ b/pkgs/by-name/ep/epgstation/package.nix
@@ -130,7 +130,7 @@ buildNpmPackage rec {
     description = "DVR software compatible with Mirakurun";
     homepage = "https://github.com/l3tnun/EPGStation";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     mainProgram = "epgstation";
   };
 }
diff --git a/pkgs/by-name/in/intel-media-sdk/package.nix b/pkgs/by-name/in/intel-media-sdk/package.nix
index 12b89950abda..a1d507cc600e 100644
--- a/pkgs/by-name/in/intel-media-sdk/package.nix
+++ b/pkgs/by-name/in/intel-media-sdk/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation rec {
     mainProgram = "mfx-tracer-config";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      midchildan
       pjungkamp
     ];
     knownVulnerabilities = [
diff --git a/pkgs/by-name/ma/macfuse-stubs/package.nix b/pkgs/by-name/ma/macfuse-stubs/package.nix
index fdd513bb1561..9bad96b8b772 100644
--- a/pkgs/by-name/ma/macfuse-stubs/package.nix
+++ b/pkgs/by-name/ma/macfuse-stubs/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
       project website</link>.
     '';
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
 
     # macFUSE as a whole includes code with restrictions on commercial
     # redistribution. However, the build artifacts that we actually touch for
diff --git a/pkgs/by-name/ma/mackerel-agent/package.nix b/pkgs/by-name/ma/mackerel-agent/package.nix
index 19a0e921f91b..9d27d996a930 100644
--- a/pkgs/by-name/ma/mackerel-agent/package.nix
+++ b/pkgs/by-name/ma/mackerel-agent/package.nix
@@ -44,6 +44,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "mackerel-agent";
     homepage = "https://github.com/mackerelio/mackerel-agent";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/mi/mirakurun/package.nix b/pkgs/by-name/mi/mirakurun/package.nix
index 37e7c70f2be4..7c259dc01fee 100644
--- a/pkgs/by-name/mi/mirakurun/package.nix
+++ b/pkgs/by-name/mi/mirakurun/package.nix
@@ -75,6 +75,6 @@ buildNpmPackage rec {
     description = "Resource manager for TV tuners";
     homepage = "https://github.com/Chinachu/Mirakurun";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ny/nyancat/package.nix b/pkgs/by-name/ny/nyancat/package.nix
index 93595fcae53d..6a773068b8b7 100644
--- a/pkgs/by-name/ny/nyancat/package.nix
+++ b/pkgs/by-name/ny/nyancat/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Nyancat in your terminal, rendered through ANSI escape sequences";
     homepage = "https://nyancat.dakko.us";
     license = lib.licenses.ncsa;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "nyancat";
   };
diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
index fdf5f537ed31..17c524e55408 100644
--- a/pkgs/by-name/on/onscripter/package.nix
+++ b/pkgs/by-name/on/onscripter/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Japanese visual novel scripting engine";
     license = lib.licenses.gpl2Plus;
     mainProgram = "onscripter";
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/po/powerline-symbols/package.nix b/pkgs/by-name/po/powerline-symbols/package.nix
index 8c23ea08da83..b22c0036a9a2 100644
--- a/pkgs/by-name/po/powerline-symbols/package.nix
+++ b/pkgs/by-name/po/powerline-symbols/package.nix
@@ -12,7 +12,7 @@ runCommand "powerline-symbols-${version}"
     meta = {
       inherit (powerline.meta) license;
       priority = (powerline.meta.priority or lib.meta.defaultPriority) + 1;
-      maintainers = with lib.maintainers; [ midchildan ];
+      maintainers = [ ];
     };
   }
   ''
diff --git a/pkgs/by-name/sd/sd-local/package.nix b/pkgs/by-name/sd/sd-local/package.nix
index 180b3f44e448..3ea7c7915be5 100644
--- a/pkgs/by-name/sd/sd-local/package.nix
+++ b/pkgs/by-name/sd/sd-local/package.nix
@@ -24,6 +24,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "sd-local";
     homepage = "https://github.com/screwdriver-cd/sd-local";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ti/tilix/package.nix b/pkgs/by-name/ti/tilix/package.nix
index d6062973e4a4..52878816bbb6 100644
--- a/pkgs/by-name/ti/tilix/package.nix
+++ b/pkgs/by-name/ti/tilix/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gnunn1.github.io/tilix-web";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      midchildan
       jtbx
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/tr/trafficserver/package.nix b/pkgs/by-name/tr/trafficserver/package.nix
index b4e4e4ec8c7f..1233cc3b83ee 100644
--- a/pkgs/by-name/tr/trafficserver/package.nix
+++ b/pkgs/by-name/tr/trafficserver/package.nix
@@ -195,7 +195,7 @@ stdenv.mkDerivation (finalAttrs: {
       large intranets by maximizing existing and available bandwidth.
     '';
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ midchildan ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index ef4c0a8dd252..fe3f52b3c8db 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -82,7 +82,6 @@ let
           homepage = "https://github.com/skk-dev/dict";
           maintainers = with lib.maintainers; [
             yuriaisaka
-            midchildan
           ];
           platforms = lib.platforms.all;
         };
