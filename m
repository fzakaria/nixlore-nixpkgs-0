From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.meep: remove gsl
Date: Wed, 25 Nov 2026 00:23:27 +0000
Message-ID: <592750.patch.493a350a8319@nixpkgs.nixlore.dev>
In-Reply-To: <592750@nixpkgs.nixlore.dev>
References: <592750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592750/commits/493a350a8319f2be60ae9c580f46c83c504db545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gsl dependency has been remove in version 1.36.0
---
 pkgs/development/python-modules/meep/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index 980736c68e01..1c446866eb11 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -14,7 +14,6 @@
   fftw,
   hdf5-mpi,
   swig,
-  gsl,
   harminv,
   libctl,
   libgdsii,
@@ -58,7 +57,6 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    gsl
     blas
     lapack
     fftw
@@ -67,7 +65,6 @@ buildPythonPackage rec {
     libctl
     libgdsii
     guile
-    gsl
     mpb
   ];
 
