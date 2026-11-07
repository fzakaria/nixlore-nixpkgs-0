From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper-desktop: 2.13.0 -> 3.1.0
Date: Sat, 07 Nov 2026 06:13:09 +0000
Message-ID: <584302.patch.eabc725a5a7c@nixpkgs.nixlore.dev>
In-Reply-To: <584302@nixpkgs.nixlore.dev>
References: <584302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584302/commits/eabc725a5a7c1ae5756b080fb4d73c0570c5a9d4
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Automattic/harper/releases/tag/v3.1.0
---
 pkgs/by-name/ha/harper-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 751e8d60146d..8334cc5df886 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "harper-desktop";
-  version = "2.13.0";
+  version = "3.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
-    hash = "sha256-Kcg+S403OrPFMnLfwSFSOzOMjg/3OdrA5ABlAYWiBUU=";
+    hash = "sha256-nBu7zXHulD3DzeVFQJjniPCXlnQm/3XoWAge4hyZuPI=";
   };
 
   sourceRoot = ".";
