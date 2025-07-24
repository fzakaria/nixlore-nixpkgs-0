From: "Povl Filip Sonne-Frederiksen" <22501790+pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump cupy version change cython dependency
Date: Thu, 24 Jul 2025 14:34:37 +0000
Message-ID: <428078.patch.f88adefe4b27@nixpkgs.nixlore.dev>
In-Reply-To: <428078@nixpkgs.nixlore.dev>
References: <428078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428078/commits/f88adefe4b27a7e65251fe919a682308c1a61b94
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Povl Filip Sonne-Frederiksen <22501790+pfmephisto@users.noreply.github.com>
---
 pkgs/development/python-modules/cupy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index a8f0cde1f0ca..a859ed5abb41 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  cython_0,
+  cython_3_1,
   fastrlock,
   numpy,
   wheel,
@@ -58,7 +58,7 @@ let
 in
 buildPythonPackage rec {
   pname = "cupy";
-  version = "13.3.0";
+  version = "13.5.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     owner = "cupy";
     repo = "cupy";
     tag = "v${version}";
-    hash = "sha256-eQZwOGCaWZ4b0JCHZlrPHVQVXQwSkibHb02j0czAMt8=";
+    hash = "sha256-8RgyvsU3lnt6nO0J1tiLBOdYsX0jJkjPH/SpKQz4o7s=";
     fetchSubmodules = true;
   };
 
@@ -87,7 +87,7 @@ buildPythonPackage rec {
     setuptools
     wheel
     addDriverRunpath
-    cython_0
+    cython_3_1
     cudaPackages.cuda_nvcc
   ];
 
