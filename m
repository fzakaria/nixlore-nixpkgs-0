From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] goredo: update working source and homepage URL
Date: Thu, 04 Jun 2026 09:30:09 +0000
Message-ID: <527897.patch.e3c16097ed33@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897/commits/e3c16097ed335e4c0132af82743b0903fa3395c8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goredo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index cd4bdde31003..43647269d1d6 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
   version = "2.6.0";
 
   src = fetchurl {
-    url = "http://www.goredo.cypherpunks.ru/download/goredo-${finalAttrs.version}.tar.zst";
+    url = "http://www.goredo.stargrave.org/download/goredo-${finalAttrs.version}.tar.zst";
     hash = "sha256-XTL/otfCKC55TsUBBVors2kgFpOFh+6oekOOafOhcUs=";
   };
 
@@ -64,7 +64,7 @@ buildGoModule (finalAttrs: {
   meta = {
     outputsToInstall = [ "out" ];
     description = "Makefile replacement that sucks less";
-    homepage = "https://www.goredo.cypherpunks.ru";
+    homepage = "http://www.goredo.stargrave.org/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.spacefrogg ];
   };
