From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepods: 0.2.5 -> 1.0.4
Date: Fri, 20 Nov 2026 01:38:29 +0000
Message-ID: <590699.patch.f481619ac081@nixpkgs.nixlore.dev>
In-Reply-To: <590699@nixpkgs.nixlore.dev>
References: <590699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590699/commits/f481619ac08134c2d807d3536c4a187617f3dc4c
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/librepods-org/librepods/releases/tag/v1.0.4
---
 pkgs/by-name/li/librepods/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
index ce628a991a7e..27c110c69ff8 100644
--- a/pkgs/by-name/li/librepods/package.nix
+++ b/pkgs/by-name/li/librepods/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librepods";
-  version = "0.2.5";
+  version = "1.0.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "librepods-org";
     repo = "librepods";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6l1WjwjDbv5e3tDaWo9+XSEjr9ge/hKysIkeUqyiO4U=";
+    hash = "sha256-R84mSviNoDAh5uQhUKBnsOf850E8fCHvDlWKWCBtZF4=";
   };
 
   sourceRoot = "source/linux";
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/librepods-org/librepods";
     description = "AirPods liberated from Apple's ecosystem";
+    changelog = "https://github.com/librepods-org/librepods/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     mainProgram = "librepods";
     maintainers = with lib.maintainers; [
