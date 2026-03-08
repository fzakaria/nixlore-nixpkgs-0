From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages: update hackage-packages.nix
Date: Sun, 08 Mar 2026 04:11:51 +0000
Message-ID: <497811.patch.fb96c045e4fb@nixpkgs.nixlore.dev>
In-Reply-To: <497811@nixpkgs.nixlore.dev>
References: <497811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497811/commits/fb96c045e4fbc23d012a4d5554584c2d924c50aa
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e5c9fd2841c4..be20e1d64e06 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -50048,8 +50048,6 @@ self: {
       ];
       description = "An embedded language for accelerated array processing";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -230476,8 +230474,6 @@ self: {
       ];
       description = "A simple type class for success/failure computations. (deprecated)";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -723542,8 +723538,6 @@ self: {
       ];
       description = "Utilities";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
