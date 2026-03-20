From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop Scriptkiddi
Date: Fri, 20 Mar 2026 20:16:02 +0000
Message-ID: <501744.patch.f9f2df411aa5@nixpkgs.nixlore.dev>
In-Reply-To: <501744@nixpkgs.nixlore.dev>
References: <501744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501744/commits/f9f2df411aa530cad7c32f4048664766201d3c64
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                            | 7 -------
 pkgs/by-name/fe/febio-studio/package.nix                   | 2 +-
 pkgs/by-name/fe/febio/package.nix                          | 2 +-
 pkgs/by-name/gi/gif-for-cli/package.nix                    | 2 +-
 pkgs/by-name/li/litecli/package.nix                        | 2 +-
 pkgs/by-name/pr/precice-config-visualizer/package.nix      | 2 +-
 pkgs/by-name/pr/precice/package.nix                        | 2 +-
 pkgs/development/python-modules/googlemaps/default.nix     | 2 +-
 pkgs/development/python-modules/hass-nabucasa/default.nix  | 1 -
 pkgs/development/python-modules/m3u8/default.nix           | 2 +-
 pkgs/development/python-modules/nutils/default.nix         | 2 +-
 .../python-modules/openrouteservice/default.nix            | 2 +-
 pkgs/development/python-modules/pyprecice/default.nix      | 2 +-
 pkgs/development/python-modules/snitun/default.nix         | 2 +-
 pkgs/development/python-modules/stringly/default.nix       | 2 +-
 pkgs/development/python-modules/treelog/default.nix        | 2 +-
 pkgs/development/python-modules/x256/default.nix           | 2 +-
 .../tools/github-changelog-generator/default.nix           | 1 -
 pkgs/tools/misc/gams/default.nix                           | 2 +-
 19 files changed, 16 insertions(+), 25 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4b13f7911470..8aa27d7a06de 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24244,13 +24244,6 @@
     githubId = 149248;
     name = "Christian Rackerseder";
   };
-  Scriptkiddi = {
-    email = "nixos@scriptkiddi.de";
-    matrix = "@fritz.otlinghaus:helsinki-systems.de";
-    github = "Scriptkiddi";
-    githubId = 3598650;
-    name = "Fritz Otlinghaus";
-  };
   Scrumplex = {
     name = "Sefa Eyeoglu";
     email = "contact@scrumplex.net";
diff --git a/pkgs/by-name/fe/febio-studio/package.nix b/pkgs/by-name/fe/febio-studio/package.nix
index 09613f96e9b3..4b96436c4fbb 100644
--- a/pkgs/by-name/fe/febio-studio/package.nix
+++ b/pkgs/by-name/fe/febio-studio/package.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     homepage = "https://febio.org/";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
index 28427d15792b..c7c2604d7ed1 100644
--- a/pkgs/by-name/fe/febio/package.nix
+++ b/pkgs/by-name/fe/febio/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     homepage = "https://febio.org/";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/gi/gif-for-cli/package.nix b/pkgs/by-name/gi/gif-for-cli/package.nix
index 30811fbf8b21..8afdc6765c1d 100644
--- a/pkgs/by-name/gi/gif-for-cli/package.nix
+++ b/pkgs/by-name/gi/gif-for-cli/package.nix
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication {
     longDescription = "Takes in a GIF, short video, or a query to the Tenor GIF API and converts it to animated ASCII art.";
     homepage = "https://github.com/google/gif-for-cli";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
     mainProgram = "gif-for-cli";
   };
 }
diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
index ef60038997db..d34e2c998601 100644
--- a/pkgs/by-name/li/litecli/package.nix
+++ b/pkgs/by-name/li/litecli/package.nix
@@ -53,6 +53,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://litecli.com";
     changelog = "https://github.com/dbcli/litecli/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/pr/precice-config-visualizer/package.nix b/pkgs/by-name/pr/precice-config-visualizer/package.nix
index 8a4d02bbc1fa..f9965d1261bc 100644
--- a/pkgs/by-name/pr/precice-config-visualizer/package.nix
+++ b/pkgs/by-name/pr/precice-config-visualizer/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication {
     homepage = "https://github.com/precice/config-visualizer";
     description = "Small python tool for visualizing the preCICE xml configuration";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
     mainProgram = "precice-config-visualizer";
   };
 }
diff --git a/pkgs/by-name/pr/precice/package.nix b/pkgs/by-name/pr/precice/package.nix
index 2ca7f4de3476..88b346343492 100644
--- a/pkgs/by-name/pr/precice/package.nix
+++ b/pkgs/by-name/pr/precice/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PreCICE stands for Precise Code Interaction Coupling Environment";
     homepage = "https://precice.org/";
     license = with lib.licenses; [ lgpl3Only ];
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
     mainProgram = "precice-tools";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/development/python-modules/googlemaps/default.nix b/pkgs/development/python-modules/googlemaps/default.nix
index 504a45d1fefe..5a2f2ad9e866 100644
--- a/pkgs/development/python-modules/googlemaps/default.nix
+++ b/pkgs/development/python-modules/googlemaps/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/googlemaps/google-maps-services-python";
     changelog = "https://github.com/googlemaps/google-maps-services-python/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 65ab1d21255d..5c87162801c2 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -90,7 +90,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       fab
-      Scriptkiddi
     ];
   };
 })
diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
index a70d819080c5..bc5cc6f7fecf 100644
--- a/pkgs/development/python-modules/m3u8/default.nix
+++ b/pkgs/development/python-modules/m3u8/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/globocom/m3u8";
     changelog = "https://github.com/globocom/m3u8/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
index d09efcba7390..d9ab2d22112d 100644
--- a/pkgs/development/python-modules/nutils/default.nix
+++ b/pkgs/development/python-modules/nutils/default.nix
@@ -69,6 +69,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/evalf/nutils/releases/tag/${src.tag}";
     homepage = "https://www.nutils.org/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/openrouteservice/default.nix b/pkgs/development/python-modules/openrouteservice/default.nix
index fd4ebb3b805b..8c41636cfbb1 100644
--- a/pkgs/development/python-modules/openrouteservice/default.nix
+++ b/pkgs/development/python-modules/openrouteservice/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/GIScience/openrouteservice-py";
     description = "Python API to consume openrouteservice(s) painlessly";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
index 574a91cc8e6e..35803d5eb2c5 100644
--- a/pkgs/development/python-modules/pyprecice/default.nix
+++ b/pkgs/development/python-modules/pyprecice/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/precice/python-bindings";
     changelog = "https://github.com/precice/python-bindings/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index 1540fcaec9de..fc764f2c55ec 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/NabuCasa/snitun/releases/tag/${src.tag}";
     homepage = "https://github.com/nabucasa/snitun";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/stringly/default.nix b/pkgs/development/python-modules/stringly/default.nix
index 37245f948f91..a642f441a3ee 100644
--- a/pkgs/development/python-modules/stringly/default.nix
+++ b/pkgs/development/python-modules/stringly/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     description = "Stringly: Human Readable Object Serialization";
     homepage = "https://github.com/evalf/stringly";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/treelog/default.nix b/pkgs/development/python-modules/treelog/default.nix
index f99de27d6748..a25eedf5df7b 100644
--- a/pkgs/development/python-modules/treelog/default.nix
+++ b/pkgs/development/python-modules/treelog/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "Logging framework that organizes messages in a tree structure";
     homepage = "https://github.com/evalf/treelog";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
index ef35b04cbb09..f9fcf6f366b5 100644
--- a/pkgs/development/python-modules/x256/default.nix
+++ b/pkgs/development/python-modules/x256/default.nix
@@ -20,6 +20,6 @@ buildPythonPackage rec {
     description = "Find the nearest xterm 256 color index for an RGB";
     homepage = "https://github.com/magarcia/python-x256";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/github-changelog-generator/default.nix b/pkgs/development/tools/github-changelog-generator/default.nix
index 6df22424bca2..b1d59ddf4c2d 100644
--- a/pkgs/development/tools/github-changelog-generator/default.nix
+++ b/pkgs/development/tools/github-changelog-generator/default.nix
@@ -16,7 +16,6 @@ bundlerApp {
     homepage = "https://github.com/github-changelog-generator/github-changelog-generator";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Scriptkiddi
       nicknovitski
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
index 9c4c9f976d2f..7c5b78e89d64 100644
--- a/pkgs/tools/misc/gams/default.nix
+++ b/pkgs/tools/misc/gams/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.gams.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.Scriptkiddi ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
