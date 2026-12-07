From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] freewheeling: pin to nettle_3
Date: Mon, 07 Dec 2026 22:57:58 +0000
Message-ID: <598990.patch.c00dc7321127@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/c00dc73211277005540ce5ed43ede81a03a0aa08
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225758.neFnkl4qBnyfpKwhhk6iA5FGuhSXIjJhJRN3usbbzF4@z>

---
 pkgs/by-name/fr/freewheeling/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
index 03c8aa94be87..26f066c37e32 100644
--- a/pkgs/by-name/fr/freewheeling/package.nix
+++ b/pkgs/by-name/fr/freewheeling/package.nix
@@ -17,7 +17,7 @@
   libsndfile,
   libogg,
   libx11,
-  nettle,
+  nettle_3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libogg
     libsm
     libx11
-    nettle
+    nettle_3
   ];
 
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev libxml2}/include/libxml2";
