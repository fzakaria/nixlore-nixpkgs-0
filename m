From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appium-inspector: 2026.9.2 -> 2026.11.6
Date: Sat, 28 Nov 2026 20:44:03 +0000
Message-ID: <594708.patch.91a2b8acd8eb@nixpkgs.nixlore.dev>
In-Reply-To: <594708@nixpkgs.nixlore.dev>
References: <594708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594708/commits/91a2b8acd8ebced7baa148c5b7efd60ba8eab770
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/appium/appium-inspector/compare/v2026.9.2...v2026.11.6

Changelog: https://github.com/appium/appium-inspector/releases/tag/v2026.11.6
---
 pkgs/by-name/ap/appium-inspector/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index 2a338e30df80..c3d95439d409 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_44,
+  electron_45,
   fetchFromGitHub,
   makeDesktopItem,
   makeWrapper,
@@ -14,21 +14,21 @@
 }:
 
 let
-  electron = electron_44;
+  electron = electron_45;
 in
 
 buildNpmPackage (finalAttrs: {
   pname = "appium-inspector";
-  version = "2026.9.2";
+  version = "2026.11.6";
 
   src = fetchFromGitHub {
     owner = "appium";
     repo = "appium-inspector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ePHLOHEXaigZwoCrZG18K7oYVeFEg3ZhZIKJJHyFQe8=";
+    hash = "sha256-0zt/TPYy8hy7l4/v9L11QgqBuxsiwj5l8eDO8sZHHKU=";
   };
 
-  npmDepsHash = "sha256-MvDKtSx/1w3s8NjQczEzvxSE6SmJrWb5CUpPYhSX7Ts=";
+  npmDepsHash = "sha256-5qOPdGnQXmdZkpHmacKisfI0irsx9gA0NyvR+WZXazU=";
   npmFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
@@ -105,7 +105,7 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "GUI inspector for the appium UI automation tool";
     homepage = "https://appium.github.io/appium-inspector";
-    changelog = "https://github.com/appium/appium-inspector/releases/tag/v${finalAttrs.src.tag}";
+    changelog = "https://github.com/appium/appium-inspector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     mainProgram = "appium-inspector";
     maintainers = with lib.maintainers; [ marie ];
