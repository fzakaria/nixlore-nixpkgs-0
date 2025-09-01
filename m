From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netgen: move python3Packages.pybind11 to buildInputs
Date: Mon, 01 Sep 2025 23:48:13 +0000
Message-ID: <439375.patch.c22962c6ef63@nixpkgs.nixlore.dev>
In-Reply-To: <439375@nixpkgs.nixlore.dev>
References: <439375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439375/commits/c22962c6ef63014aa9172b13e1af0ea7f64ac5c5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index 4f0eea1fd4b3..b8fab0397f30 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -114,11 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     ffmpeg
     mpi
+    python3Packages.pybind11
   ];
 
   propagatedBuildInputs = with python3Packages; [
     packaging
-    pybind11
     mpi4py
     numpy
   ];
