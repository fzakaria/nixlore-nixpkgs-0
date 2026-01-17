From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/65] python3Packages.pyfma: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:57 +0000
Message-ID: <481065.patch.5607d644673b@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/5607d644673b711797974fafcf5f8920b586f998
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfma/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfma/default.nix b/pkgs/development/python-modules/pyfma/default.nix
index 946a5f7892e1..f27b9e8d504a 100644
--- a/pkgs/development/python-modules/pyfma/default.nix
+++ b/pkgs/development/python-modules/pyfma/default.nix
@@ -3,11 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  importlib-metadata,
   numpy,
   pybind11,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -35,7 +33,7 @@ buildPythonPackage rec {
 
   buildInputs = [ pybind11 ];
 
-  dependencies = [ numpy ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
