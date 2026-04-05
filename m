From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] no need to inherit gfortran
Date: Sun, 05 Apr 2026 00:29:46 +0000
Message-ID: <506802.patch.cc3029bacc0a@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/cc3029bacc0acc1db2a053376a14232ee0b31400
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index e198e32073b3..4fee8f7d316c 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     inherit
       cppSupport
       fortranSupport
-      gfortran
       mpiSupport
       mpi
       ;
