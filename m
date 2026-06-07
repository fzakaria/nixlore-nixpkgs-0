From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-vet: 0.3.0 -> 0.3.2
Date: Sun, 07 Jun 2026 23:21:59 +0000
Message-ID: <529318.patch.d996450a980b@nixpkgs.nixlore.dev>
In-Reply-To: <529318@nixpkgs.nixlore.dev>
References: <529318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529318/commits/d996450a980b210ed01cf0146bb2c8265406eb46
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NixOS/nixpkgs-vet/blob/57a5859609fdbcdb91bd9e2e07c9532f6221a54d/CHANGELOG.md
---
 pkgs/by-name/ni/nixpkgs-vet/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
index a764d2e627c7..2901878e9a94 100644
--- a/pkgs/by-name/ni/nixpkgs-vet/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-vet/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixpkgs-vet";
-  version = "0.3.0";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "nixpkgs-vet";
-    tag = finalAttrs.version;
-    hash = "sha256-Rk1p6qAqAtl5bwg9dNZ0yc4m1yOOxybWvTwfuNcOkFQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GJhN77zLtV2fUEL5wxjcybtDqUa6ODg39d3UxuOrapo=";
   };
 
-  cargoHash = "sha256-GaQ2ldsGabsDMx1bHuZwnSvtPp1LgPkj2C07cnEBdDY=";
+  cargoHash = "sha256-zTh18jec0trJP4q3rYheHZz01lbkhpDaotuPbvgzMpo=";
 
   doCheck = false;
 
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Tool to vet (check) Nixpkgs, including its pkgs/by-name directory";
+    changelog = "https://github.com/NixOS/nixpkgs-vet/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     homepage = "https://github.com/NixOS/nixpkgs-vet";
     license = lib.licenses.mit;
     mainProgram = "nixpkgs-vet";
