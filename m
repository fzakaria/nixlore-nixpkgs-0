From: =?utf-8?q?Aleix_Bon=C3=A9?= <aleix.boneribo@bsc.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpich: fix broken urls in meta
Date: Sun, 02 Nov 2025 18:54:16 +0000
Message-ID: <457877.patch.c1258085b9e8@nixpkgs.nixlore.dev>
In-Reply-To: <457877@nixpkgs.nixlore.dev>
References: <457877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457877/commits/c1258085b9e8ab906ae33702afc13c925e152048
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 8f14c56bffe6..494f3a686e7f 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -117,9 +117,9 @@ stdenv.mkDerivation rec {
       the Message Passing Interface (MPI) standard, both version 1 and
       version 2.
     '';
-    homepage = "http://www.mcs.anl.gov/mpi/mpich2/";
+    homepage = "https://www.mpich.org";
     license = {
-      url = "http://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT";
+      url = "https://github.com/pmodels/mpich/blob/15f59ab2b740539472dfd130f7fe01b61c28bba4/COPYRIGHT";
       fullName = "MPICH license (permissive)";
     };
     maintainers = [ lib.maintainers.markuskowa ];
