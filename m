From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] rdfind: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:06 +0000
Message-ID: <598990.patch.ed3f4677c75c@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/ed3f4677c75c68f3592b3033c349422045a5ca31
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225806.olPutfYq_7WWg_smwnzbrvFfkInNqWy9O9rT4RSaHlk@z>

---
 pkgs/by-name/rd/rdfind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rd/rdfind/package.nix b/pkgs/by-name/rd/rdfind/package.nix
index a1e3e3fd9f52..8d7fe1810b4a 100644
--- a/pkgs/by-name/rd/rdfind/package.nix
+++ b/pkgs/by-name/rd/rdfind/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
-  nettle,
+  nettle_4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   # autoconf 2.73 fixes this, so we autoreconf to avoid this issue.
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ nettle ];
+  buildInputs = [ nettle_4 ];
 
   meta = {
     homepage = "https://rdfind.pauldreik.se/";
