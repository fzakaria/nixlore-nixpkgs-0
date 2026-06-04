From: "Rignchen" <rinchendemort@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] worm-hole: 4.0.1 -> 4.1.0
Date: Thu, 04 Jun 2026 23:59:06 +0000
Message-ID: <528166.patch.9f6bba49284f@nixpkgs.nixlore.dev>
In-Reply-To: <528166@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166/commits/9f6bba49284f0b62e950d394ad620d095ce26667
X-GitHub-Login: Rignchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://gitlab.com/Rignchen/worm_hole/-/releases/4.1.0
---
 pkgs/by-name/wo/worm-hole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
index 99ea468746d9..21af276e6326 100644
--- a/pkgs/by-name/wo/worm-hole/package.nix
+++ b/pkgs/by-name/wo/worm-hole/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worm-hole";
-  version = "4.0.1";
+  version = "4.1.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Rignchen";
     repo = "worm_hole";
     tag = finalAttrs.version;
-    hash = "sha256-G19bHpHpyMAGJQ9JIKBXTJDEo+UU1mRWlNTmmSUNRWo=";
+    hash = "sha256-9UYugWBKBWEjTrWkyOYTB9/0OF8xGTtbjU1Rqsu9vv4=";
   };
 
-  cargoHash = "sha256-Yo/vAO4rCPNKmVT8cxO7VjBvr3M8iYxPQanlJVc+e3E=";
+  cargoHash = "sha256-2bfcyDy9CW/pYWgcIdaWHKgU/ms+xgxa+5njxK7AyrM=";
 
   meta = {
     description = "CLI tool to easily jump between directories";
