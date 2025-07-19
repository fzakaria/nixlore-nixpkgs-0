From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.meson-python: use gitMinimal
Date: Sat, 19 Jul 2025 08:53:34 +0000
Message-ID: <426610.patch.9c926ae509ef@nixpkgs.nixlore.dev>
In-Reply-To: <426610@nixpkgs.nixlore.dev>
References: <426610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426610/commits/9c926ae509ef073304ec4b5632a52a327d9c983f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meson-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index b4099605e0e0..205b99841974 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -14,7 +14,7 @@
 
   # tests
   cython,
-  git,
+  gitMinimal,
   pytestCheckHook,
   pytest-mock,
 }:
@@ -52,7 +52,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     cython
-    git
+    gitMinimal
     pytestCheckHook
     pytest-mock
   ];
