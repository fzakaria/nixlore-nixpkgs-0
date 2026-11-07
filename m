From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artisan: 4.2.0 -> 5.0.0
Date: Sat, 07 Nov 2026 10:38:09 +0000
Message-ID: <584373.patch.137c41ae7dff@nixpkgs.nixlore.dev>
In-Reply-To: <584373@nixpkgs.nixlore.dev>
References: <584373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584373/commits/137c41ae7dff2366ce37def3c2fc54424bd50ef7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artisan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index 548a0393b39b..798891dc1e74 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -6,10 +6,10 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "artisan";
-  version = "4.2.0";
+  version = "5.0.0";
   src = fetchurl {
     url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-linux-${finalAttrs.version}.AppImage";
-    hash = "sha256-4vhdx97Y8ntj4HU2T/pHq/ZgioeY0yi+ydVcDFrHRrQ=";
+    hash = "sha256-mgnviWpJG0f3GeRTGnHNjPoddYL7VaKbYuHxzvMPEic=";
   };
 
   extraInstallCommands = ''
