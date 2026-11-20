From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsloth-desktop: 0.1.920-beta -> 0.1.926-beta
Date: Fri, 20 Nov 2026 21:41:27 +0000
Message-ID: <591017.patch.37eba1350f97@nixpkgs.nixlore.dev>
In-Reply-To: <591017@nixpkgs.nixlore.dev>
References: <591017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591017/commits/37eba1350f972904e6f6a6d7fdb544ab6035968d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsloth-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index 81ac2860fded..b9b68d4e38be 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "0.1.920-beta";
+  version = "0.1.926-beta";
 
   unsloth-desktop-unwrapped = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "unsloth-desktop-unwrapped";
@@ -34,19 +34,19 @@ let
       owner = "unslothai";
       repo = "unsloth";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-B/qQ+JZ5qEzwWxu7uCdN3xyPrG8LHYeSqvFjzqjpYBk=";
+      hash = "sha256-ogow3FEmpT3XYJ3sr8+CaYV5JSSu282g94NPKN70Lxc=";
     };
 
     cargoRoot = "studio/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
-    cargoHash = "sha256-1LzuiDSCOE8t0gAeOwoR0pby5P2X+4b9hv4Ori5aHzY=";
+    cargoHash = "sha256-0G1XDtSTvVNDrOAITnnH2u4IEakrJpKnv/SIBPr8JWc=";
 
     npmRoot = "studio/frontend";
     npmDeps = fetchNpmDeps {
       name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
       inherit (finalAttrs) src;
       sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-      hash = "sha256-65LFAlJTKWoT15K2JvJVjZOtY2ECuqJlvy/G4YCWB0U=";
+      hash = "sha256-X3rn47RhnT79HsPs+3F4KCod16/zWM8rIOpF7sAaIyM=";
     };
 
     cargoBuildFlags = [
