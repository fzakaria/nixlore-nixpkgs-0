From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dux-shell: 2.1.1 -> 2.1.2
Date: Sun, 08 Nov 2026 18:45:22 +0000
Message-ID: <585044.patch.bef29ed0343b@nixpkgs.nixlore.dev>
In-Reply-To: <585044@nixpkgs.nixlore.dev>
References: <585044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585044/commits/bef29ed0343ba550f0efa9523f8a696d94abae82
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-shell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index 467ee94889cd..16fe8047eafd 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoLatestModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
@@ -13,7 +13,7 @@
   qt6,
 }:
 
-buildGoLatestModule (
+buildGo127Module (
   finalAttrs:
   let
     qmlPkgs = with kdePackages; [
@@ -29,7 +29,7 @@ buildGoLatestModule (
   in
   {
     pname = "dux-shell";
-    version = "2.1.1";
+    version = "2.1.2";
 
     __structuredAttrs = true;
 
@@ -38,7 +38,7 @@ buildGoLatestModule (
       repo = "dux-shell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-up4L+ETx/igTj8c6gPGkSBr9W602/ck2DUNGNqaIQB8=";
+      hash = "sha256-/YVTvaV+cy80+l0RqWDsnF2nhVdLDmNmcYeXESJ6HZo=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
