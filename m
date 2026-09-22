From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readest: 0.12.8 -> 0.12.10
Date: Tue, 22 Sep 2026 17:51:05 +0000
Message-ID: <565952.patch.be736d3d1d08@nixpkgs.nixlore.dev>
In-Reply-To: <565952@nixpkgs.nixlore.dev>
References: <565952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565952/commits/be736d3d1d08c9f60da8b368586d4ef6d373aee0
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/readest/readest/releases/tag/v0.12.10
Diff: https://github.com/readest/readest/compare/v0.12.8...v0.12.10
---
 pkgs/by-name/re/readest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index a6c1cadc568d..fc443cf1ae46 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -23,13 +23,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "readest";
-  version = "0.12.8";
+  version = "0.12.10";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QPYqbmj3Gn7ghGyFfnaMx5g+ogi/Zs3eL8DmmwpwUNs=";
+    hash = "sha256-+gPuI2K3dJf+nVMPdYYGBj0rnjrMA8wu+CUs9WYI9EY=";
     fetchSubmodules = true;
   };
 
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoRoot = "../..";
-  cargoHash = "sha256-+SDs/Da3ssM59ydJHCjr90gxYTHBYwik+mKS85ZqfCI=";
+  cargoHash = "sha256-fkUL4CeCbT9XT9pB0Iixr7Gdl34RaHKEIRKFu/t7QA8=";
 
   buildAndTestSubdir = "src-tauri";
 
