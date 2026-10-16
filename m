From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] harper-desktop: 2.11.0 -> 2.13.0
Date: Fri, 16 Oct 2026 21:18:47 +0000
Message-ID: <574988.patch.6fed84c1e186@nixpkgs.nixlore.dev>
In-Reply-To: <574988@nixpkgs.nixlore.dev>
References: <574988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574988/commits/6fed84c1e186f40f8be80e9e8c582c3afed52e05
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Automattic/harper/releases/tag/v2.13.0
---
 pkgs/by-name/ha/harper-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index a8531bc7f3a0..751e8d60146d 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "harper-desktop";
-  version = "2.11.0";
+  version = "2.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
-    hash = "sha256-eNrAsEW98pCMx+UoHQA+InSKp/b54FVE0KXf8VHNfok=";
+    hash = "sha256-Kcg+S403OrPFMnLfwSFSOzOMjg/3OdrA5ABlAYWiBUU=";
   };
 
   sourceRoot = ".";
