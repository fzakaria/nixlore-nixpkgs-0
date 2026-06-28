From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintaines: remove trepetti
Date: Sun, 28 Jun 2026 19:45:26 +0000
Message-ID: <536420.patch.0a94a243e3e4@nixpkgs.nixlore.dev>
In-Reply-To: <536420@nixpkgs.nixlore.dev>
References: <536420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536420/commits/0a94a243e3e41a09aeb36cb92bf4698c9ee23438
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 669874b4515ba82311d26d0f8a0984b149d95e03)
---
 maintainers/maintainer-list.nix                       | 6 ------
 maintainers/team-list.nix                             | 1 -
 pkgs/by-name/fu/fujprog/package.nix                   | 2 +-
 pkgs/by-name/le/lemon-graph/package.nix               | 2 +-
 pkgs/by-name/ma/marker/package.nix                    | 1 -
 pkgs/by-name/no/noaa-apt/package.nix                  | 1 -
 pkgs/by-name/op/openroad/package.nix                  | 1 -
 pkgs/by-name/sv/svlint/package.nix                    | 2 +-
 pkgs/by-name/sv/svls/package.nix                      | 2 +-
 pkgs/development/python-modules/pyverilog/default.nix | 2 +-
 pkgs/development/python-modules/rfcat/default.nix     | 2 +-
 pkgs/development/python-modules/svglib/default.nix    | 2 +-
 12 files changed, 7 insertions(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 055ef818066f..0823199dae44 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28250,12 +28250,6 @@
     githubId = 207457;
     name = "Matthieu Chevrier";
   };
-  trepetti = {
-    email = "trepetti@cs.columbia.edu";
-    github = "trepetti";
-    githubId = 25440339;
-    name = "Tom Repetti";
-  };
   trespaul = {
     email = "paul@trespaul.com";
     github = "trespaul";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c8da0faad380..4781b38d3f29 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -733,7 +733,6 @@ with lib.maintainers;
       dduan
       samasaur
       stephank
-      trepetti
     ];
     scope = "Maintain Swift compiler suite for NixOS.";
     shortName = "Swift";
diff --git a/pkgs/by-name/fu/fujprog/package.nix b/pkgs/by-name/fu/fujprog/package.nix
index 87363e2402c7..be9d78e695ef 100644
--- a/pkgs/by-name/fu/fujprog/package.nix
+++ b/pkgs/by-name/fu/fujprog/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "fujprog";
     homepage = "https://github.com/kost/fujprog";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     changelog = "https://github.com/kost/fujprog/releases/tag/v${finalAttrs.version}";
   };
diff --git a/pkgs/by-name/le/lemon-graph/package.nix b/pkgs/by-name/le/lemon-graph/package.nix
index ca1ea2a627cc..21bb819ce076 100644
--- a/pkgs/by-name/le/lemon-graph/package.nix
+++ b/pkgs/by-name/le/lemon-graph/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://lemon.cs.elte.hu/trac/lemon";
     description = "Efficient library for combinatorial optimization tasks on graphs and networks";
     license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ma/marker/package.nix b/pkgs/by-name/ma/marker/package.nix
index 5a79599b0881..f22d93f73584 100644
--- a/pkgs/by-name/ma/marker/package.nix
+++ b/pkgs/by-name/ma/marker/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://fabiocolacio.github.io/Marker/";
     description = "Markdown editor for the Linux desktop made with GTK3";
     maintainers = with lib.maintainers; [
-      trepetti
       aleksana
     ];
     license = lib.licenses.gpl3Plus;
diff --git a/pkgs/by-name/no/noaa-apt/package.nix b/pkgs/by-name/no/noaa-apt/package.nix
index 43a451a2c90b..9790b51beee7 100644
--- a/pkgs/by-name/no/noaa-apt/package.nix
+++ b/pkgs/by-name/no/noaa-apt/package.nix
@@ -60,7 +60,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://noaa-apt.mbernardi.com.ar/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      trepetti
       tmarkus
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 295af9848ab8..c93e1076f5ed 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -183,7 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     mainProgram = "openroad";
     maintainers = with lib.maintainers; [
-      trepetti
       hzeller
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/sv/svlint/package.nix b/pkgs/by-name/sv/svlint/package.nix
index ab034ccce9f5..816b2e51d2c7 100644
--- a/pkgs/by-name/sv/svlint/package.nix
+++ b/pkgs/by-name/sv/svlint/package.nix
@@ -26,6 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/dalance/svlint";
     changelog = "https://github.com/dalance/svlint/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sv/svls/package.nix b/pkgs/by-name/sv/svls/package.nix
index 6afe43436a5d..21c7f35669ac 100644
--- a/pkgs/by-name/sv/svls/package.nix
+++ b/pkgs/by-name/sv/svls/package.nix
@@ -22,6 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "svls";
     homepage = "https://github.com/dalance/svls";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
index 02bfa9ff45d5..a22a0abfba21 100644
--- a/pkgs/development/python-modules/pyverilog/default.nix
+++ b/pkgs/development/python-modules/pyverilog/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PyHDI/Pyverilog";
     description = "Python-based Hardware Design Processing Toolkit for Verilog HDL";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
index 58acfd52f50a..689706172c31 100644
--- a/pkgs/development/python-modules/rfcat/default.nix
+++ b/pkgs/development/python-modules/rfcat/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     description = "Swiss Army knife of sub-GHz ISM band radio";
     homepage = "https://github.com/atlas0fd00m/rfcat";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
     changelog = "https://github.com/atlas0fd00m/rfcat/releases/tag/v${version}";
   };
 }
diff --git a/pkgs/development/python-modules/svglib/default.nix b/pkgs/development/python-modules/svglib/default.nix
index 24e202a5aa23..a9be7a710a11 100644
--- a/pkgs/development/python-modules/svglib/default.nix
+++ b/pkgs/development/python-modules/svglib/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/deeplook/svglib";
     changelog = "https://github.com/deeplook/svglib/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ trepetti ];
+    maintainers = [ ];
   };
 }
