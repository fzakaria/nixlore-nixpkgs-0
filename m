From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove hqurve
Date: Sat, 04 Apr 2026 10:58:08 +0000
Message-ID: <506573.patch.a01d719cdc6e@nixpkgs.nixlore.dev>
In-Reply-To: <506573@nixpkgs.nixlore.dev>
References: <506573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506573/commits/a01d719cdc6e2b39e40c78514a3b08f6ed7c806c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 6 ------
 pkgs/applications/misc/openbangla-keyboard/default.nix | 5 +----
 pkgs/applications/science/math/labplot/default.nix     | 2 +-
 pkgs/by-name/cu/cubiomes-viewer/package.nix            | 2 +-
 pkgs/by-name/ja/java-language-server/package.nix       | 2 +-
 pkgs/by-name/ju/junction/package.nix                   | 1 -
 pkgs/by-name/lo/lorien/package.nix                     | 2 +-
 pkgs/by-name/pd/pdfchain/package.nix                   | 2 +-
 pkgs/by-name/sp/space-cadet-pinball/package.nix        | 5 +----
 9 files changed, 7 insertions(+), 20 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25a9eb1f0272..d0745d1d8729 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10856,12 +10856,6 @@
     githubId = 44043764;
     name = "Liam Hupfer";
   };
-  hqurve = {
-    email = "hqurve@outlook.com";
-    github = "hqurve";
-    githubId = 53281855;
-    name = "hqurve";
-  };
   hraban = {
     email = "hraban@0brg.net";
     github = "hraban";
diff --git a/pkgs/applications/misc/openbangla-keyboard/default.nix b/pkgs/applications/misc/openbangla-keyboard/default.nix
index 510402f40417..005345179886 100644
--- a/pkgs/applications/misc/openbangla-keyboard/default.nix
+++ b/pkgs/applications/misc/openbangla-keyboard/default.nix
@@ -73,10 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "openbangla-gui";
     homepage = "https://openbangla.github.io/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      hqurve
-      johnrtitor
-    ];
+    maintainers = with lib.maintainers; [ johnrtitor ];
     platforms = lib.platforms.linux;
     # never built on aarch64-linux since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
index f1f07f250b81..9e01f7107d78 100644
--- a/pkgs/applications/science/math/labplot/default.nix
+++ b/pkgs/applications/science/math/labplot/default.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation rec {
       lgpl3Plus
       mit
     ];
-    maintainers = with lib.maintainers; [ hqurve ];
+    maintainers = [ ];
     mainProgram = "labplot2";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
index 1978424fedf1..ba3d71172f1f 100644
--- a/pkgs/by-name/cu/cubiomes-viewer/package.nix
+++ b/pkgs/by-name/cu/cubiomes-viewer/package.nix
@@ -71,6 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     platforms = lib.platforms.all;
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ hqurve ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ja/java-language-server/package.nix b/pkgs/by-name/ja/java-language-server/package.nix
index afcf58970e4e..234270d9cb12 100644
--- a/pkgs/by-name/ja/java-language-server/package.nix
+++ b/pkgs/by-name/ja/java-language-server/package.nix
@@ -71,6 +71,6 @@ maven.buildMavenPackage {
     mainProgram = "java-language-server";
     homepage = "https://github.com/georgewfraser/java-language-server";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hqurve ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ju/junction/package.nix b/pkgs/by-name/ju/junction/package.nix
index c6e995abf3f9..531b7a91d4b5 100644
--- a/pkgs/by-name/ju/junction/package.nix
+++ b/pkgs/by-name/ju/junction/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Choose the application to open files and links";
     homepage = "https://apps.gnome.org/Junction/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ hqurve ];
     teams = [ lib.teams.gnome-circle ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 0bebd281ef00..ad69944d35d6 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -135,7 +135,7 @@ stdenv.mkDerivation rec {
     '';
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ hqurve ];
+    maintainers = [ ];
     mainProgram = "lorien";
   };
 }
diff --git a/pkgs/by-name/pd/pdfchain/package.nix b/pkgs/by-name/pd/pdfchain/package.nix
index 0041dc48f548..e755f2331169 100644
--- a/pkgs/by-name/pd/pdfchain/package.nix
+++ b/pkgs/by-name/pd/pdfchain/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     description = "Graphical user interface for the PDF Toolkit (PDFtk)";
     homepage = "https://pdfchain.sourceforge.io";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ hqurve ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "pdfchain";
   };
diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
index 32777f439b80..d10ad63b21a7 100644
--- a/pkgs/by-name/sp/space-cadet-pinball/package.nix
+++ b/pkgs/by-name/sp/space-cadet-pinball/package.nix
@@ -76,10 +76,7 @@ stdenv.mkDerivation rec {
       unfree
       mit
     ];
-    maintainers = with lib.maintainers; [
-      hqurve
-      nadiaholmquist
-    ];
+    maintainers = with lib.maintainers; [ nadiaholmquist ];
     platforms = lib.platforms.all;
     mainProgram = "SpaceCadetPinball";
   };
