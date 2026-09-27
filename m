From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.editdistpy: add pkg-resources-backport
Date: Sun, 27 Sep 2026 20:14:04 +0000
Message-ID: <567621.patch.12a6d767c1b2@nixpkgs.nixlore.dev>
In-Reply-To: <567621@nixpkgs.nixlore.dev>
References: <567621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567621/commits/12a6d767c1b2a3d40feb47401a7439f268697878
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editdistpy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/editdistpy/default.nix b/pkgs/development/python-modules/editdistpy/default.nix
index 1ff194c42743..cf97a6dd2272 100644
--- a/pkgs/development/python-modules/editdistpy/default.nix
+++ b/pkgs/development/python-modules/editdistpy/default.nix
@@ -5,8 +5,9 @@
 
   pytestCheckHook,
 
-  setuptools,
   cython,
+  pkg-resources-backport,
+  setuptools,
 
   symspellpy,
   numpy,
@@ -26,8 +27,9 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    setuptools
     cython
+    pkg-resources-backport
+    setuptools
   ];
 
   # error: infinite recursion encountered
