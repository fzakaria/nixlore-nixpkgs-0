From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-autodoc-typehints: 3.2.0 -> 3.4.0
Date: Thu, 09 Oct 2025 11:27:37 +0000
Message-ID: <450248.patch.6cf50d7e1e0a@nixpkgs.nixlore.dev>
In-Reply-To: <450248@nixpkgs.nixlore.dev>
References: <450248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450248/commits/6cf50d7e1e0aeb2f90d693ca34ef1cd028ea473a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/sphinx-autodoc-typehints/releases/tag/3.4.0
---
 .../python-modules/sphinx-autodoc-typehints/default.nix    | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
index 200af582e86b..f06e3580fddc 100644
--- a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
@@ -4,26 +4,23 @@
   fetchPypi,
   hatch-vcs,
   hatchling,
-  pythonOlder,
   sphinx,
   pytestCheckHook,
 }:
 
 let
   pname = "sphinx-autodoc-typehints";
-  version = "3.2.0";
+  version = "3.4.0";
 in
 
 buildPythonPackage {
   inherit pname version;
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "sphinx_autodoc_typehints";
     inherit version;
-    hash = "sha256-EHrJi8i0g3ICyIwHNtWdbaRAduZaDX19VDp4Yx9mKps=";
+    hash = "sha256-oknrcmSdBbS4fUKgykIln1UEmg/xVTk0FGP1nkslasU=";
   };
 
   pythonRelaxDeps = [ "sphinx" ];
