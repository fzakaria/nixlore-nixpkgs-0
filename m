From: "Rignchen" <rinchendemort@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] worm-hole: 4.1.0 -> 4.1.1
Date: Thu, 04 Jun 2026 23:59:07 +0000
Message-ID: <528166.patch.071e2302bb76@nixpkgs.nixlore.dev>
In-Reply-To: <528166@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166/commits/071e2302bb76d596171fb19ebcd73ca312bd77e1
X-GitHub-Login: Rignchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://gitlab.com/Rignchen/worm_hole/-/releases/4.1.1
---
 pkgs/by-name/wo/worm-hole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
index 21af276e6326..5b0dccf786fd 100644
--- a/pkgs/by-name/wo/worm-hole/package.nix
+++ b/pkgs/by-name/wo/worm-hole/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worm-hole";
-  version = "4.1.0";
+  version = "4.1.1";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Rignchen";
     repo = "worm_hole";
     tag = finalAttrs.version;
-    hash = "sha256-9UYugWBKBWEjTrWkyOYTB9/0OF8xGTtbjU1Rqsu9vv4=";
+    hash = "sha256-f8+PYPWzVMtBovgComgpKaibQhbxhmQjK6RKFpWU0CA=";
   };
 
-  cargoHash = "sha256-2bfcyDy9CW/pYWgcIdaWHKgU/ms+xgxa+5njxK7AyrM=";
+  cargoHash = "sha256-fCREYEFLkotyzaMv/ki/0Ht/TS1aXryaE5fapC3F5qs=";
 
   meta = {
     description = "CLI tool to easily jump between directories";
