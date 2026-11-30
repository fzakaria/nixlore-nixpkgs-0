From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] twenty: 2.62.0 -> 2.65.0
Date: Mon, 30 Nov 2026 20:10:48 +0000
Message-ID: <595770.patch.4d54456d053a@nixpkgs.nixlore.dev>
In-Reply-To: <595770@nixpkgs.nixlore.dev>
References: <595770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595770/commits/4d54456d053aaa18019ca718e499aa833baed7f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 465eb593615a0fb2b4eff7dec1beb0b1ac891ea9)
---
 pkgs/by-name/tw/twenty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
index 6afddbe43337..409841a96005 100644
--- a/pkgs/by-name/tw/twenty/package.nix
+++ b/pkgs/by-name/tw/twenty/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "twenty";
-  version = "2.62.0";
+  version = "2.65.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "twentyhq";
     repo = "twenty";
     tag = "twenty/v${finalAttrs.version}";
-    hash = "sha256-XiX6grfzwj6FMdDPb9UnSyHXaYZko8FHylDLkfN4bYU=";
+    hash = "sha256-6Dr63fqAmfUjP3XSfenDwtPkokUBc67GXnMBaL+XulU=";
   };
 
   postPatch = ''
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-Yapq4leJ5H/krxFTjEsS/iHuJptcgSySKwAPOS71fyA=";
+    hash = "sha256-2DQcqcN0z7rqG7JhtXROd6EEDLOt1ukOBLkB350pDJc=";
   };
 
   preBuild = ''
