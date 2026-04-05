From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] sort arg
Date: Sun, 05 Apr 2026 00:29:28 +0000
Message-ID: <506802.patch.988ca03ba2c7@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/988ca03ba2c7a54a33a698b8a3749126055dfa9f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 029abc59f41e..231737fbb1fb 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -4,17 +4,17 @@
   fetchFromGitHub,
   cmake,
   removeReferencesTo,
-  cppSupport ? true,
-  fortranSupport ? false,
   gfortran,
   zlib,
   libaec,
-  mpiSupport ? false,
   mpi,
+  jdk,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
+  cppSupport ? true,
+  fortranSupport ? false,
+  mpiSupport ? false,
   javaSupport ? false,
-  jdk,
   threadsafe ? false,
   apiVersion ? "v200",
   testers,
