From: "user" <email@generic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Format package
Date: Sat, 13 Dec 2025 01:23:59 +0000
Message-ID: <470318.patch.41084405b88d@nixpkgs.nixlore.dev>
In-Reply-To: <470318@nixpkgs.nixlore.dev>
References: <470318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470318/commits/41084405b88d491836803c43251aad2b374d5b6e
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hatsune-miku-linux-cursors/package.nix     | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
index dac3845af748..1fd02c3c5e47 100644
--- a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
+++ b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
@@ -1,16 +1,12 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  nix-update-script,
-}:
+{ lib, stdenvNoCC, fetchurl, nix-update-script, }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hatsune-miku-cursors";
   version = "1.2.6";
 
   src = fetchurl {
-    url = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
+    url =
+      "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
     hash = "sha256-ahPuw5KJN1dbw1Q1QQ8nZBDImSRdDKmMf54cwj8fJok=";
   };
 
@@ -31,9 +27,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Hatsune Miku cursor theme.";
-    homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
+    homepage =
+      "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
     license = lib.licenses.unlicense;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.civilterrorist ];
   };
-})
\ No newline at end of file
+})
