From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] safe-chain: 1.5.25 -> 1.5.30
Date: Sat, 28 Nov 2026 12:26:42 +0000
Message-ID: <594557.patch.d678360d58cc@nixpkgs.nixlore.dev>
In-Reply-To: <594557@nixpkgs.nixlore.dev>
References: <594557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594557/commits/d678360d58cccd1ea1fd08d32f98d5973f0a925a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safe-chain/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/safe-chain/package.nix b/pkgs/by-name/sa/safe-chain/package.nix
index 3b90184bd00e..1fbcadfd342c 100644
--- a/pkgs/by-name/sa/safe-chain/package.nix
+++ b/pkgs/by-name/sa/safe-chain/package.nix
@@ -5,7 +5,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "safe-chain";
-  version = "1.5.25";
+  version = "1.5.30";
 
   __structuredAttrs = true;
 
@@ -13,7 +13,7 @@ buildNpmPackage (finalAttrs: {
     owner = "AikidoSec";
     repo = "safe-chain";
     tag = finalAttrs.version;
-    hash = "sha256-bWSNimc6DERPoHzS7Fr22R2eHhJyEWNo7a95a/qwLVE=";
+    hash = "sha256-HMVnsRXZC6r+2OAbVyuQ4Ux2cKEzoZgvwMRdXhr0dLE=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage (finalAttrs: {
   '';
 
   dontNpmBuild = true;
-  npmDepsHash = "sha256-LjuQ31NYepEZBS8PNSEDmRpNMSB+gYM/DbZHDjCBw3s=";
+  npmDepsHash = "sha256-8WJ932QfvPUE3CG1Je5Np6KSD6zt6yxmVS8tAXZB4Gg=";
   npmWorkspace = "packages/safe-chain";
 
   postInstall = ''
