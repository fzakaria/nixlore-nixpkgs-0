From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy: 2.5.4 -> 2.5.5
Date: Mon, 16 Nov 2026 16:52:38 +0000
Message-ID: <589092.patch.aef31cd8f856@nixpkgs.nixlore.dev>
In-Reply-To: <589092@nixpkgs.nixlore.dev>
References: <589092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589092/commits/aef31cd8f85619360e0965d7bd88df0307999dde
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numpy/numpy/compare/v2.5.4...v2.5.5

Changelog: https://github.com/numpy/numpy/releases/tag/v2.5.5
---
 pkgs/development/python-modules/numpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 3501ffc21155..d1ae96e60386 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -42,7 +42,7 @@ assert blas.isILP64 == lapack.isILP64;
 
 buildPythonPackage (finalAttrs: {
   pname = "numpy";
-  version = "2.5.4";
+  version = "2.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     repo = "numpy";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-5vOI8VItWGgsks5qDeVuodhHbKa6WC2ZzWYJZICJuwI=";
+    hash = "sha256-I7miNrY1occ/HcT2Ib55kVw3PS2GyfrE3t1M0JEXgv0=";
   };
 
   patches = [
