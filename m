From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.levenshtein: pin to cython_3_2
Date: Thu, 08 Oct 2026 18:09:39 +0000
Message-ID: <571813.patch.d8ea82354cdf@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/d8ea82354cdf96abef8d4824b5c3c53cd5caa669
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/levenshtein/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index 6d81e2d45e23..bffe7e36ce9b 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   cmake,
-  cython,
+  cython_3_2,
   ninja,
   scikit-build-core,
   rapidfuzz-cpp,
@@ -25,7 +25,7 @@ buildPythonPackage (finalAtts: {
 
   build-system = [
     cmake
-    cython
+    cython_3_2
     ninja
     scikit-build-core
   ];
