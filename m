From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] remove enable parallel building
Date: Sun, 05 Apr 2026 00:29:23 +0000
Message-ID: <506802.patch.752d1f4be9f3@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/752d1f4be9f3829716a317c8e1f0e34363a5151c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the default for cmake
---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index c94f6f75b7ab..f9ea08c12f18 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -127,8 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
         popd
       '';
 
-  enableParallelBuilding = true;
-
   meta = {
     description = "Data model, library, and file format for storing and managing data";
     longDescription = ''
