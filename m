From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf2svg: remove unused gtk2 dependency
Date: Thu, 23 Jul 2026 22:18:36 +0000
Message-ID: <545056.patch.a2d7b92facfd@nixpkgs.nixlore.dev>
In-Reply-To: <545056@nixpkgs.nixlore.dev>
References: <545056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545056/commits/a2d7b92facfd3597f18f0cae8be7501daef3ca6a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was removed upstream: https://github.com/dawbarton/pdf2svg/issues/7
---
 pkgs/by-name/pd/pdf2svg/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdf2svg/package.nix b/pkgs/by-name/pd/pdf2svg/package.nix
index ad1b4e895cca..abd85239cdd9 100644
--- a/pkgs/by-name/pd/pdf2svg/package.nix
+++ b/pkgs/by-name/pd/pdf2svg/package.nix
@@ -5,7 +5,6 @@
   autoreconfHook,
   pkg-config,
   cairo,
-  gtk2,
   poppler,
 }:
 
@@ -27,7 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     poppler
-    gtk2
   ];
 
   meta = {
