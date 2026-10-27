From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper-desktop: 2.13.0 -> 3.0.0
Date: Tue, 27 Oct 2026 05:17:36 +0000
Message-ID: <579534.patch.76cc4cad763f@nixpkgs.nixlore.dev>
In-Reply-To: <579534@nixpkgs.nixlore.dev>
References: <579534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579534/commits/76cc4cad763f8d33144b8000d0db0f1708633ff9
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Automattic/harper/releases/tag/v3.0.0
---
 pkgs/by-name/ha/harper-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 751e8d60146d..24e8f6af7df9 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "harper-desktop";
-  version = "2.13.0";
+  version = "3.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
-    hash = "sha256-Kcg+S403OrPFMnLfwSFSOzOMjg/3OdrA5ABlAYWiBUU=";
+    hash = "sha256-zvxe7ytph64CDaIbcCCBKsarOBpRPNjs9n24lhkmGSc=";
   };
 
   sourceRoot = ".";
