From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpxtool: 0.40.0 -> 0.40.3
Date: Wed, 25 Nov 2026 06:07:34 +0000
Message-ID: <592845.patch.8925f9cbd581@nixpkgs.nixlore.dev>
In-Reply-To: <592845@nixpkgs.nixlore.dev>
References: <592845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592845/commits/8925f9cbd581c6958910de70098f665e2ca6fe82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpxtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpxtool/package.nix b/pkgs/by-name/vp/vpxtool/package.nix
index e60070ee6ac0..99646a2a15b7 100644
--- a/pkgs/by-name/vp/vpxtool/package.nix
+++ b/pkgs/by-name/vp/vpxtool/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vpxtool";
-  version = "0.40.0";
+  version = "0.40.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "francisdb";
     repo = "vpxtool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q89b206s3suHKGnFG5RyIZusyELhMKV73SIdNr6oEO0=";
+    hash = "sha256-arl3vfImt7GfeueFSpLI2xcdXqSygs3fDiWmDkm3oKE=";
   };
 
-  cargoHash = "sha256-p1n9k/1t8xoRgiowMhRDTWFxRboombZ9M2bGpNL9qE8=";
+  cargoHash = "sha256-OxIfqeOXW2C6svfCWN/fBnzIP9N58WAK6iUQThMRx/E=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
