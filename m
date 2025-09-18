From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.llvmlite: 0.45.0rc1 -> 0.45.0
Date: Thu, 18 Sep 2025 23:42:03 +0000
Message-ID: <444165.patch.423762ff1230@nixpkgs.nixlore.dev>
In-Reply-To: <444165@nixpkgs.nixlore.dev>
References: <444165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444165/commits/423762ff1230d7d88fe44751da0e4be4d6e3b75f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/llvmlite/compare/v0.45.0rc1...v0.45.0

Changelog: https://github.com/numba/llvmlite/blob/v0.45.0/CHANGE_LOG
---
 pkgs/development/python-modules/llvmlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index b81f40392fa3..18a36351c067 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -26,7 +26,7 @@ in
 
 buildPythonPackage rec {
   pname = "llvmlite";
-  version = "0.45.0rc1";
+  version = "0.45.0";
   pyproject = true;
 
   disabled = isPyPy || pythonAtLeast "3.14";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "numba";
     repo = "llvmlite";
     tag = "v${version}";
-    hash = "sha256-wMTNtUuslCjopyfF6FAtfJAR0zuWjL8N8G16UKiplN0=";
+    hash = "sha256-xONYpDGsx6lhbAjAqwFx5Vo3PxeFsblhZxkxTSjMWOE=";
   };
 
   build-system = [ setuptools ];
