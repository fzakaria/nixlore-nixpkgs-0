From: "user" <email@generic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Formatted with treefmt
Date: Sat, 13 Dec 2025 01:24:01 +0000
Message-ID: <470318.patch.050fdcb936ab@nixpkgs.nixlore.dev>
In-Reply-To: <470318@nixpkgs.nixlore.dev>
References: <470318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470318/commits/050fdcb936ab8fce857f5f6a8e56dee8b10a75a5
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hatsune-miku-linux-cursors/package.nix       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
index 482a6abda5b1..3f8204d3c5ce 100644
--- a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
+++ b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
@@ -1,12 +1,16 @@
-{ lib, stdenvNoCC, fetchurl, nix-update-script, }:
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hatsune-miku-windows-linux-cursors";
   version = "1.2.6";
 
   src = fetchurl {
-    url =
-      "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
+    url = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
     hash = "sha256-ahPuw5KJN1dbw1Q1QQ8nZBDImSRdDKmMf54cwj8fJok=";
   };
 
@@ -27,8 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Hatsune Miku cursor theme.";
-    homepage =
-      "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
+    homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
     license = lib.licenses.unlicense;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.civilterrorist ];
