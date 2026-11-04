From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: 2.150.0 -> 2.151.0
Date: Wed, 04 Nov 2026 01:04:26 +0000
Message-ID: <582940.patch.3256d9ecfac9@nixpkgs.nixlore.dev>
In-Reply-To: <582940@nixpkgs.nixlore.dev>
References: <582940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582940/commits/3256d9ecfac9cd1fcca3bfc872b33788b1a33bd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendeley/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendeley/package.nix b/pkgs/by-name/me/mendeley/package.nix
index 60ff5d5f969d..9e6dce2e13e7 100644
--- a/pkgs/by-name/me/mendeley/package.nix
+++ b/pkgs/by-name/me/mendeley/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mendeley";
-  version = "2.150.0";
+  version = "2.151.0";
 
   src = fetchurl {
     url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-SSvL2GprttW3goYP6G47qmkZwJL5XF1Vv2kwh362wGg=";
+    hash = "sha256-UH5R0sP5dTsL5jyQpe6kAPZ9G1pPBepsH9whVEdDWjM=";
   };
 
   strictDeps = true;
