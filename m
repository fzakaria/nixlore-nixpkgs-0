From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python3Packages.pymorphy3: 2.0.4 -> 2.0.6
Date: Wed, 22 Oct 2025 08:57:06 +0000
Message-ID: <454488.patch.69f35351053c@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/69f35351053c4981dccf2d54a9554ffa60865d08
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/no-plagiarism/pymorphy3/compare/2.0.4...2.0.6
---
 pkgs/development/python-modules/pymorphy3/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
index 2dae40f22cb5..a2273ea72efa 100644
--- a/pkgs/development/python-modules/pymorphy3/default.nix
+++ b/pkgs/development/python-modules/pymorphy3/default.nix
@@ -7,8 +7,7 @@
   setuptools,
 
   # dependencies
-  dawg-python,
-  docopt,
+  dawg2-python,
   pymorphy3-dicts-ru,
   pymorphy3-dicts-uk,
 
@@ -19,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pymorphy3";
-  version = "2.0.4";
+  version = "2.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "no-plagiarism";
     repo = "pymorphy3";
     tag = version;
-    hash = "sha256-Ula2OQ80dcGeMlXauehXnlEkHLjjm4jZn39eFNltbEA=";
+    hash = "sha256-5s5v6+vMCeyn/73G5uUfRtTGkkqa7RNW8/r1v3Ay4us=";
   };
 
   build-system = [
@@ -34,8 +33,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    dawg-python
-    docopt
+    dawg2-python
     pymorphy3-dicts-ru
     pymorphy3-dicts-uk
   ];
