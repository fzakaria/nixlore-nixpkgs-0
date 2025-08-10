From: "Kate" <kate@tempergate.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] far2l: remove PCRE, m4 and debugpy dependencies
Date: Sun, 10 Aug 2025 05:33:50 +0000
Message-ID: <432441.patch.7b8ed1d4cbe0@nixpkgs.nixlore.dev>
In-Reply-To: <432441@nixpkgs.nixlore.dev>
References: <432441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432441/commits/7b8ed1d4cbe03001cbb5e728a0cc7863e929f9e5
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That dependencies are not  used for project build
---
 pkgs/by-name/fa/far2l/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index f959d10c2a27..bb6cd600697d 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -6,7 +6,6 @@
   cmake,
   ninja,
   pkg-config,
-  m4,
   perl,
   bash,
   xdg-utils,
@@ -55,7 +54,6 @@ stdenv.mkDerivation rec {
     cmake
     ninja
     pkg-config
-    m4
     perl
     makeWrapper
   ];
@@ -70,7 +68,6 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals withMultiArc [
       libarchive
-      pcre
     ]
     ++ lib.optionals withNetRocks [
       openssl
@@ -84,7 +81,6 @@ stdenv.mkDerivation rec {
       [
         python
         cffi
-        debugpy
         pcpp
       ]
     );
