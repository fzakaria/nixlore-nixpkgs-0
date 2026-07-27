From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.svg2tikz: 3.3.4 -> 3.3.6
Date: Mon, 27 Jul 2026 19:48:04 +0000
Message-ID: <546408.patch.6f276b03caab@nixpkgs.nixlore.dev>
In-Reply-To: <546408@nixpkgs.nixlore.dev>
References: <546408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546408/commits/6f276b03caab5f46df37587d5f27e0d73c875dba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xyz2tex/svg2tikz/compare/v3.3.4...v3.3.6

Changelog: https://github.com/xyz2tex/svg2tikz/blob/v3.3.6/CHANGELOG.md
---
 pkgs/development/python-modules/svg2tikz/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
index e9caf8ad705e..d19fd794ac74 100644
--- a/pkgs/development/python-modules/svg2tikz/default.nix
+++ b/pkgs/development/python-modules/svg2tikz/default.nix
@@ -5,12 +5,13 @@
   poetry-core,
   inkex,
   lxml,
+  pygobject3,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "svg2tikz";
-  version = "3.3.4";
+  version = "3.3.6";
 
   pyproject = true;
 
@@ -18,7 +19,7 @@ buildPythonPackage rec {
     owner = "xyz2tex";
     repo = "svg2tikz";
     tag = "v${version}";
-    hash = "sha256-hIVxrUqT9g3e8eKdz1xPqRBiN62BPLav+xPHm6WCAqw=";
+    hash = "sha256-0Bp+nr/jlu9eJqMQOlBwsmr468qUgxJqgLK2VDNT9yY=";
   };
 
   build-system = [
@@ -28,11 +29,13 @@ buildPythonPackage rec {
   dependencies = [
     inkex
     lxml
+    pygobject3
   ];
 
   pythonRelaxDeps = [
     "inkex"
     "lxml"
+    "pygobject"
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
