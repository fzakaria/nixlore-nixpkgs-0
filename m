From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] DEFAULT_API_VERSION -> HDF5_DEFAULT_API_VERSION
Date: Sun, 05 Apr 2026 00:29:34 +0000
Message-ID: <506802.patch.936051a7608c@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/936051a7608c18dc28b9c978edc4a126ef67a39f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 51b58874ca7a..985e732de818 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
     (lib.cmakeBool "HDF5_ALLOW_UNSUPPORTED" allowUnsupported)
-    (lib.cmakeFeature "DEFAULT_API_VERSION" apiVersion)
+    (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
     (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "${placeholder "out"}/lib/cmake/hdf5")
   ];
 
