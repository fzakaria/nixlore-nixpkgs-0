From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/51] knot-dns: remove explcit nettle dependency
Date: Mon, 07 Dec 2026 22:57:53 +0000
Message-ID: <598990.patch.2d5c31e6b728@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/2d5c31e6b728246bc88414710ff3f464ae5110dc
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
