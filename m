From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] suitesparse_5_3: drop alias
Date: Tue, 07 Apr 2026 03:56:28 +0000
Message-ID: <507472.patch.c6601ac24b9e@nixpkgs.nixlore.dev>
In-Reply-To: <507472@nixpkgs.nixlore.dev>
References: <507472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507472/commits/c6601ac24b9e8450634c66e0bf403a8a45c58f17
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix         | 3 +--
 pkgs/top-level/release-alternatives.nix | 4 ++--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 137e33c59f98..e3d15c568913 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11627,8 +11627,7 @@ with pkgs;
     lapack = lapack-ilp64;
   };
 
-  suitesparse_5_3 = callPackage ../development/libraries/science/math/suitesparse { };
-  suitesparse = suitesparse_5_3;
+  suitesparse = callPackage ../development/libraries/science/math/suitesparse { };
 
   trilinos-mpi = trilinos.override { withMPI = true; };
 
diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
index d988265f7735..2b8e9c37daf8 100644
--- a/pkgs/top-level/release-alternatives.nix
+++ b/pkgs/top-level/release-alternatives.nix
@@ -18,7 +18,7 @@ let
     "rspamd"
     "octopus"
     "superlu"
-    "suitesparse_5_3"
+    "suitesparse"
     "scs"
     "scalapack"
     "petsc"
@@ -94,7 +94,7 @@ let
   blas64Users = [
     "rspamd"
     "sundials"
-    "suitesparse_5_3"
+    "suitesparse"
     "petsc"
     "cholmod-extra"
     "arpack"
