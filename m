From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nova-filters: fix src and remove homepage
Date: Thu, 24 Sep 2026 17:21:33 +0000
Message-ID: <566582.patch.376cd14f2452@nixpkgs.nixlore.dev>
In-Reply-To: <566582@nixpkgs.nixlore.dev>
References: <566582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566582/commits/376cd14f2452e3689b8ce77d3f92f3951c02a6f4
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nova-filters/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nova-filters/package.nix b/pkgs/by-name/no/nova-filters/package.nix
index 0f550853bab7..d871d996f90c 100644
--- a/pkgs/by-name/no/nova-filters/package.nix
+++ b/pkgs/by-name/no/nova-filters/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.2-2";
 
   src = fetchurl {
-    url = "https://klingt.org/~tim/nova-filters/nova-filters_${finalAttrs.version}.tar.gz";
+    url = "https://web.archive.org/web/20170515222356/http://klingt.org/~tim/nova-filters/nova-filters_${finalAttrs.version}.tar.gz";
     hash = "sha256-0WgxMDjhx2b39FKRwLrm8LrTO5nS0xE7+bRwQfcmBpg=";
   };
 
@@ -42,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "LADSPA plugins based on filters of nova";
-    homepage = "http://klingt.org/~tim/nova-filters/";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.unix;
