From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.pyosmium: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:50 +0000
Message-ID: <479981.patch.f9aa79e9a7b3@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/f9aa79e9a7b342e36c086cee5819cd1e39956670
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyosmium/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
index 2928d134a2c3..7ad9f2b2cc3f 100644
--- a/pkgs/development/python-modules/pyosmium/default.nix
+++ b/pkgs/development/python-modules/pyosmium/default.nix
@@ -10,7 +10,6 @@
   bzip2,
   zlib,
   pybind11,
-  pythonOlder,
   pytest-httpserver,
   pytestCheckHook,
   setuptools,
@@ -26,7 +25,7 @@ buildPythonPackage rec {
   version = "4.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7" || isPyPy;
+  disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "osmcode";
