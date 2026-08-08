From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lammps: categorize arguments
Date: Sat, 08 Aug 2026 07:52:05 +0000
Message-ID: <550417.patch.cdb943b05c89@nixpkgs.nixlore.dev>
In-Reply-To: <550417@nixpkgs.nixlore.dev>
References: <550417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550417/commits/cdb943b05c89945419f1bbced3663af836142514
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index 7eea3d5d9355..45fd0092df2e 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -2,14 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  pkg-config,
+  cmake,
+  python3,
+
+  # buildInputs
   libpng,
   gzip,
   fftw,
   blas,
   lapack,
-  python3,
-  cmake,
-  pkg-config,
+
   # Available list of packages can be found near here:
   #
   # - https://github.com/lammps/lammps/blob/develop/cmake/CMakeLists.txt#L222
