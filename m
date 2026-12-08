From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] knot-dns: remove explcit nettle dependency
Date: Tue, 08 Dec 2026 13:13:53 +0000
Message-ID: <599239.patch.f7b7700cfa96@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239/commits/f7b7700cfa967ab14c32458445c12ca0c28869e8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knot-dns/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index bc2249e772a8..8ff8e9b8e40a 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -10,7 +10,6 @@
   libidn2,
   libunistring,
   systemdLibs,
-  nettle,
   libedit,
   zlib,
   libiconv,
@@ -73,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     liburcu
     libidn2
     libunistring
-    nettle
     libedit
     libiconv
     lmdb
