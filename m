From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npq: 3.27.5 -> 3.27.7
Date: Sun, 06 Dec 2026 05:35:41 +0000
Message-ID: <598209.patch.63d711550a6f@nixpkgs.nixlore.dev>
In-Reply-To: <598209@nixpkgs.nixlore.dev>
References: <598209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598209/commits/63d711550a6f6cc6116b5d3c97f680f83c9abe2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
index f98937e86c9e..cb78c4631ba0 100644
--- a/pkgs/by-name/np/npq/package.nix
+++ b/pkgs/by-name/np/npq/package.nix
@@ -9,13 +9,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "npq";
-  version = "3.27.5";
+  version = "3.27.7";
 
   src = fetchFromGitHub {
     owner = "lirantal";
     repo = "npq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BAjPRkjKYy8PIZ+wNnlbLMMNUL1hb9ucQfhgandrfro=";
+    hash = "sha256-nSeoX8aYSLzAvx8ud6xSPizGA1+fica+VSgRumonnnU=";
   };
 
   topPackagesFile = fetchurl {
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
 
   stdenv = stdenvNoCC;
 
-  npmDepsHash = "sha256-kmSfsBoULFrqiscamBk30UhNWVWtSXJM6kcGfxEVwNY=";
+  npmDepsHash = "sha256-E1yzroB8/oHyu/hSJPclujiuEimjKd+ku/RQvwl67L8=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
