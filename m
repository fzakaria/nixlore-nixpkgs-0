From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.nbformat: drop pep440 dependency
Date: Tue, 17 Nov 2026 09:42:33 +0000
Message-ID: <589427.patch.07d3f1b79e1e@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/07d3f1b79e1e03f6b1782fca41af96b02fecba79
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbformat/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbformat/default.nix b/pkgs/development/python-modules/nbformat/default.nix
index f41152d1b6ec..b0fef6656de6 100644
--- a/pkgs/development/python-modules/nbformat/default.nix
+++ b/pkgs/development/python-modules/nbformat/default.nix
@@ -9,7 +9,6 @@
   jsonschema,
   jupyter-core,
   traitlets,
-  pep440,
   pytestCheckHook,
   testpath,
 }:
@@ -39,7 +38,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "nbformat" ];
 
   nativeCheckInputs = [
-    pep440
     pytestCheckHook
     testpath
   ];
