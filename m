From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/43] python3Packages.pykakasi: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:12 +0000
Message-ID: <481332.patch.77a5ff56b659@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/77a5ff56b659016ca0a3a5657a5522a6aabce1b5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykakasi/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pykakasi/default.nix b/pkgs/development/python-modules/pykakasi/default.nix
index 3ea76b573612..cbb3d467ec26 100644
--- a/pkgs/development/python-modules/pykakasi/default.nix
+++ b/pkgs/development/python-modules/pykakasi/default.nix
@@ -3,12 +3,10 @@
   buildPythonPackage,
   deprecated,
   fetchFromGitea,
-  importlib-resources,
   jaconv,
   py-cpuinfo,
   pytest-benchmark,
   pytestCheckHook,
-  pythonOlder,
   setuptools-scm,
 }:
 
@@ -30,8 +28,7 @@ buildPythonPackage rec {
   dependencies = [
     jaconv
     deprecated
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  ];
 
   nativeCheckInputs = [
     py-cpuinfo
