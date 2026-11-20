From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsloth-desktop: 0.1.916-beta -> 0.1.920-beta
Date: Fri, 20 Nov 2026 18:16:32 +0000
Message-ID: <590944.patch.d48b660a1dd9@nixpkgs.nixlore.dev>
In-Reply-To: <590944@nixpkgs.nixlore.dev>
References: <590944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590944/commits/d48b660a1dd99b9dd0da45e8309f54a7f68dd159
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsloth-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index e78c892bbfde..81ac2860fded 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "0.1.916-beta";
+  version = "0.1.920-beta";
 
   unsloth-desktop-unwrapped = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "unsloth-desktop-unwrapped";
@@ -34,19 +34,19 @@ let
       owner = "unslothai";
       repo = "unsloth";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-/vrAV950EfvCnZlG6rW/y40S1jL3RDGkVicun2HCyp0=";
+      hash = "sha256-B/qQ+JZ5qEzwWxu7uCdN3xyPrG8LHYeSqvFjzqjpYBk=";
     };
 
     cargoRoot = "studio/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
-    cargoHash = "sha256-LxEmOwuXJEQpUzixaD3z43ZoIiyinjnMn/s0Ksr9VGY=";
+    cargoHash = "sha256-1LzuiDSCOE8t0gAeOwoR0pby5P2X+4b9hv4Ori5aHzY=";
 
     npmRoot = "studio/frontend";
     npmDeps = fetchNpmDeps {
       name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
       inherit (finalAttrs) src;
       sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-      hash = "sha256-W+yBYFeW5Tm+aMiF+hWjWwq7J15pv8nZ7tgzizpBTYg=";
+      hash = "sha256-65LFAlJTKWoT15K2JvJVjZOtY2ECuqJlvy/G4YCWB0U=";
     };
 
     cargoBuildFlags = [
