From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Run formatter.
Date: Mon, 08 Dec 2025 06:01:11 +0000
Message-ID: <468885.patch.c2026786d818@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/c2026786d818ee24aa48cea0d775cfd0ab235bbc
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
index 0f6df1001587..80e76422e726 100644
--- a/pkgs/by-name/co/commandbox/package.nix
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenvNoCC
-, fetchzip
-, makeWrapper
-, jdk11_headless
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  jdk11_headless,
 }:
 
 let
@@ -39,9 +40,9 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "CommandBox CFML CLI, package manager, and embedded CFML server";
-    homepage    = "https://www.ortussolutions.com/products/commandbox";
-    license     = licenses.asl20;
-    platforms   = platforms.linux;
+    homepage = "https://www.ortussolutions.com/products/commandbox";
+    license = licenses.asl20;
+    platforms = platforms.linux;
     mainProgram = "box";
     maintainers = with lib.maintainers; [
       tombert
