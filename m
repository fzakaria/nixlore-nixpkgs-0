From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ipopt: remove unused CXXDEFS
Date: Mon, 20 Oct 2025 18:01:44 +0000
Message-ID: <453929.patch.f037a5f4d152@nixpkgs.nixlore.dev>
In-Reply-To: <453929@nixpkgs.nixlore.dev>
References: <453929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453929/commits/f037a5f4d152661216b9b5e4b003c7268b50c309
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipopt/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index 3470e43be4f4..5e7ca10778d3 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -28,12 +28,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-85fUBMwQtG+RWQYk9YzdZYK3CYcDKgWroo4blhVWBzE=";
   };
 
-  CXXDEFS = [
-    "-DHAVE_RAND"
-    "-DHAVE_CSTRING"
-    "-DHAVE_CSTDIO"
-  ];
-
   configureFlags =
     lib.optionals enableAMPL [
       "--with-asl-cflags=-I${libamplsolver}/include"
