From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: 1.11.0 -> 1.12.0
Date: Sat, 21 Nov 2026 21:42:21 +0000
Message-ID: <591486.patch.fe999af8473e@nixpkgs.nixlore.dev>
In-Reply-To: <591486@nixpkgs.nixlore.dev>
References: <591486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591486/commits/fe999af8473ef7507a4fc36d13024eab91abc1ba
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Dygmalab/Bazecor/releases/tag/v1.12.0
---
 pkgs/by-name/ba/bazecor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index fddaf0c7ca95..a08688166bd2 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -6,11 +6,11 @@
 }:
 appimageTools.wrapAppImage (finalAttrs: {
   pname = "bazecor";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchurl {
     url = "https://github.com/Dygmalab/Bazecor/releases/download/v${finalAttrs.version}/Bazecor-${finalAttrs.version}-x64.AppImage";
-    hash = "sha256-8mTTEiKhBdqyDMKJn25XM6Q0ITEa6/P2fmFvl2L2scM=";
+    hash = "sha256-qrcYe3h6zmiOn3IrO4c26LqTF9mDDPFa0o5R4GLq7T4=";
   };
 
   contents = appimageTools.extract {
