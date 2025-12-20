From: "Isaac Hesslegrave" <isaac.hesslegrave@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archipelago: 0.6.4 -> 0.6.5
Date: Sat, 20 Dec 2025 01:38:22 +0000
Message-ID: <472572.patch.5bf889578df5@nixpkgs.nixlore.dev>
In-Reply-To: <472572@nixpkgs.nixlore.dev>
References: <472572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472572/commits/5bf889578df5b675469062939af041d6c5384c47
X-GitHub-Login: HeadedBranch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archipelago/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
index 01a345330bb9..8c751b6909d9 100644
--- a/pkgs/by-name/ar/archipelago/package.nix
+++ b/pkgs/by-name/ar/archipelago/package.nix
@@ -17,10 +17,10 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "archipelago";
-  version = "0.6.4";
+  version = "0.6.5";
   src = fetchurl {
     url = "https://github.com/ArchipelagoMW/Archipelago/releases/download/${finalAttrs.version}/Archipelago_${finalAttrs.version}_linux-x86_64.AppImage";
-    hash = "sha256-7yzRYLmrOuiubXOu/ljuBsWvphdJ+07v0LJD0Ae8BTQ=";
+    hash = "sha256-06EFpnMMz+yqqHDuUDw9AMBd0a0Ay7oVkzD4mna7XeM=";
   };
 
   dontUnpack = true;
