From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rcon: remove unused pcre dependency
Date: Thu, 23 Jul 2026 15:44:34 +0000
Message-ID: <544903.patch.8e056efb6a0e@nixpkgs.nixlore.dev>
In-Reply-To: <544903@nixpkgs.nixlore.dev>
References: <544903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544903/commits/8e056efb6a0e685711a22ded7a75668da8219f31
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
closes #533273

Validated using diffoscope, package output is identical with and without pcre.
No mention of pcre in upstream sources.
---
 pkgs/by-name/rc/rcon/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rc/rcon/package.nix b/pkgs/by-name/rc/rcon/package.nix
index c19772fe4d8c..02f8e1764841 100644
--- a/pkgs/by-name/rc/rcon/package.nix
+++ b/pkgs/by-name/rc/rcon/package.nix
@@ -7,7 +7,6 @@
   glib,
   libbsd,
   check,
-  pcre,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libbsd
     check
-    pcre
   ];
 
   postPatch = ''
