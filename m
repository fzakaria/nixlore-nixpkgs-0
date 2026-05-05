From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpich: set license to mpich2
Date: Tue, 05 May 2026 12:56:42 +0000
Message-ID: <516853.patch.093591b535e1@nixpkgs.nixlore.dev>
In-Reply-To: <516853@nixpkgs.nixlore.dev>
References: <516853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516853/commits/093591b535e118553f4c37f1451d10bde141cdea
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index ae7ca1448294..88f5673a4494 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -160,10 +160,7 @@ stdenv.mkDerivation rec {
       version 2.
     '';
     homepage = "http://www.mcs.anl.gov/mpi/mpich2/";
-    license = {
-      url = "http://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT";
-      fullName = "MPICH license (permissive)";
-    };
+    license = lib.licenses.mpich2;
     maintainers = [ lib.maintainers.markuskowa ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
