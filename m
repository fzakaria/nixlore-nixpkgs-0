From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove eigengrau
Date: Wed, 18 Mar 2026 18:59:09 +0000
Message-ID: <501102.patch.c6ef33f6e63d@nixpkgs.nixlore.dev>
In-Reply-To: <501102@nixpkgs.nixlore.dev>
References: <501102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501102/commits/c6ef33f6e63d3e27449ffe26905713bf8f6ca1d3
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/by-name/ba/ballerina/package.nix              | 2 +-
 pkgs/by-name/fo/forge-mtg/package.nix              | 1 -
 pkgs/by-name/ra/rabtap/package.nix                 | 2 +-
 pkgs/by-name/x-/x-create-mouse-void/package.nix    | 2 +-
 pkgs/development/python-modules/pyisbn/default.nix | 2 +-
 6 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29a9579edae8..6e0127ede19f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7626,12 +7626,6 @@
     githubId = 25820532;
     name = "Luca Schwan";
   };
-  eigengrau = {
-    email = "seb@schattenkopie.de";
-    name = "Sebastian Reuße";
-    github = "eigengrau";
-    githubId = 4939947;
-  };
   eikek = {
     email = "eike.kettner@posteo.de";
     github = "eikek";
diff --git a/pkgs/by-name/ba/ballerina/package.nix b/pkgs/by-name/ba/ballerina/package.nix
index 97d9984747ca..0e22e4e91589 100644
--- a/pkgs/by-name/ba/ballerina/package.nix
+++ b/pkgs/by-name/ba/ballerina/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     mainProgram = "bal";
     license = lib.licenses.asl20;
     platforms = openjdk.meta.platforms;
-    maintainers = with lib.maintainers; [ eigengrau ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
 }
diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 0c0f1848403a..0d29bfd50b6a 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -140,7 +140,6 @@ maven.buildMavenPackage {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       dyegoaurelio
-      eigengrau
     ];
   };
 }
diff --git a/pkgs/by-name/ra/rabtap/package.nix b/pkgs/by-name/ra/rabtap/package.nix
index efd480ad6d10..3490c772fcb0 100644
--- a/pkgs/by-name/ra/rabtap/package.nix
+++ b/pkgs/by-name/ra/rabtap/package.nix
@@ -25,6 +25,6 @@ buildGoModule (finalAttrs: {
     description = "RabbitMQ wire tap and swiss army knife";
     license = lib.licenses.gpl3Only;
     homepage = "https://github.com/jandelgado/rabtap";
-    maintainers = with lib.maintainers; [ eigengrau ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/x-/x-create-mouse-void/package.nix b/pkgs/by-name/x-/x-create-mouse-void/package.nix
index 254e92734cb5..e50192e6ea7c 100644
--- a/pkgs/by-name/x-/x-create-mouse-void/package.nix
+++ b/pkgs/by-name/x-/x-create-mouse-void/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "Creates an undecorated black window and prevents the mouse from entering that window";
     platforms = lib.platforms.unix;
     license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ eigengrau ];
+    maintainers = [ ];
     mainProgram = "x-create-mouse-void";
   };
 }
diff --git a/pkgs/development/python-modules/pyisbn/default.nix b/pkgs/development/python-modules/pyisbn/default.nix
index 18a47ca48574..0b5b037afd71 100644
--- a/pkgs/development/python-modules/pyisbn/default.nix
+++ b/pkgs/development/python-modules/pyisbn/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     description = "Python module for working with 10- and 13-digit ISBNs";
     homepage = "https://github.com/JNRowe/pyisbn";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ eigengrau ];
+    maintainers = [ ];
   };
 }
