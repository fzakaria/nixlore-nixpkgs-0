From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/51] rdfind: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:19 +0000
Message-ID: <598990.patch.a4e1c99d4ac5@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/a4e1c99d4ac5ea1393f4d4ecdfa71a57a73feb32
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
