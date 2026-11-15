From: "Prasurjya Pran Borah" <96339995+iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm: 0.7.6 -> 0.8.0
Date: Sun, 15 Nov 2026 09:21:48 +0000
Message-ID: <588519.patch.4188752a1676@nixpkgs.nixlore.dev>
In-Reply-To: <588519@nixpkgs.nixlore.dev>
References: <588519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588519/commits/4188752a16765c9927b379133481e3fc4c9e0d66
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/om/omniwm/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index 57a2d273772c..e4de7bde4b7b 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "omniwm";
-  version = "0.7.6";
+  version = "0.8.0";
 
   src = fetchurl {
     url = "https://github.com/OmniNull/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
-    hash = "sha256-7IxhRqbyGnnhxArHDWESF2K5PPU80wjmPrROis4g/Nw=";
+    hash = "sha256-b3+z4hHeOoPncrExgAaAyz0g1MY4gRofAhIP0iXwPMc=";
   };
 
   sourceRoot = "OmniWM.app";
@@ -51,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "OmniWM";
     platforms = [ "aarch64-darwin" ];
     maintainers = with lib.maintainers; [
+      iamppborah
       mmfallacy
       samiser
     ];
