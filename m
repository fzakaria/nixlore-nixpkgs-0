From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] comment fix
Date: Sun, 05 Apr 2026 00:29:41 +0000
Message-ID: <506802.patch.37de46f678d6@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/37de46f678d6c6c77b5c380ffce8e331a6e4e8c3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 1897445eb7e5..7896b01ad065 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "lib/cmake/hdf5")
   ];
 
-  # the mpi related tests are time consuming and flaky
+  # mpi related tests are time consuming and flaky
   doCheck = !mpiSupport;
 
   nativeCheckInputs = [ ctestCheckHook ] + lib.optional mpiSupport mpiCheckPhaseHook;
