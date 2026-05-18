From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbdime: 4.0.3 -> 4.0.4
Date: Mon, 18 May 2026 21:51:29 +0000
Message-ID: <521732.patch.06a59dcb2bc9@nixpkgs.nixlore.dev>
In-Reply-To: <521732@nixpkgs.nixlore.dev>
References: <521732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521732/commits/06a59dcb2bc99dfa13d158ca5fe372562794026a
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbdime/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index a618d326079d..cad0d615b67c 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -14,7 +14,6 @@
   gitpython,
   jinja2,
   jupyter-server,
-  jupyter-server-mathjax,
   nbformat,
   pygments,
   requests,
@@ -22,19 +21,18 @@
 
   # tests
   gitMinimal,
-  pytest-tornado,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "nbdime";
-  version = "4.0.3";
+  version = "4.0.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YqtQp1goJSPEUBFEufMUIh27rtBAPBL9cPak/MUy7CQ=";
+    hash = "sha256-jNJez+61EF1WMjfX9k60dIBY+6m7qas4kqH/YeF3zhY=";
   };
 
   build-system = [
@@ -48,7 +46,6 @@ buildPythonPackage rec {
     gitpython
     jinja2
     jupyter-server
-    jupyter-server-mathjax
     nbformat
     pygments
     requests
@@ -57,7 +54,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     gitMinimal
-    pytest-tornado
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
@@ -91,7 +87,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/jupyter/nbdime";
-    changelog = "https://github.com/jupyter/nbdime/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/jupyter/nbdime/blob/v${version}/CHANGELOG.md";
     description = "Tools for diffing and merging of Jupyter notebooks";
     license = lib.licenses.bsd3;
     maintainers = [ ];
