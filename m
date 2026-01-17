From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/65] python3Packages.pep517: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:53 +0000
Message-ID: <481065.patch.a8bc3071cd4a@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/a8bc3071cd4a12d8d37a46d5f261257a84e58e76
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pep517/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
index 65f806d6778b..c289334dc2ca 100644
--- a/pkgs/development/python-modules/pep517/default.nix
+++ b/pkgs/development/python-modules/pep517/default.nix
@@ -4,9 +4,6 @@
   fetchPypi,
   flit-core,
   tomli,
-  pythonOlder,
-  importlib-metadata,
-  zipp,
   pytestCheckHook,
   setuptools,
   testpath,
@@ -28,10 +25,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     tomli
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [
-    importlib-metadata
-    zipp
   ];
 
   nativeCheckInputs = [
