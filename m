From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atftp: 0.8.0 -> 0.8.1
Date: Mon, 13 Apr 2026 12:37:28 +0000
Message-ID: <509555.patch.046be2151563@nixpkgs.nixlore.dev>
In-Reply-To: <509555@nixpkgs.nixlore.dev>
References: <509555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509555/commits/046be2151563e9f89294e31eb7bec1857b523fca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atftp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atftp/package.nix b/pkgs/by-name/at/atftp/package.nix
index ad83c6487259..6204948caa8a 100644
--- a/pkgs/by-name/at/atftp/package.nix
+++ b/pkgs/by-name/at/atftp/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atftp";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/atftp/atftp-${finalAttrs.version}.tar.gz";
-    hash = "sha256-3yqgicdnD56rQOVZjl0stqWC3FGCkm6lC01pDk438xY=";
+    hash = "sha256-lsvb0vFmFcicnbNr6bMG3hdtmhwD3LjLd3Ylv+BovCs=";
   };
 
   # fix test script
