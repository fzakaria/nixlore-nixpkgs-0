From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitnr: 0.3.0 -> 0.3.1
Date: Sat, 29 Aug 2026 08:48:32 +0000
Message-ID: <557635.patch.eb9e2ac8759f@nixpkgs.nixlore.dev>
In-Reply-To: <557635@nixpkgs.nixlore.dev>
References: <557635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557635/commits/eb9e2ac8759f5825604c6996406774e54e781ca5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitnr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitnr/package.nix b/pkgs/by-name/gi/gitnr/package.nix
index 9319ffafcb18..948b65986dd4 100644
--- a/pkgs/by-name/gi/gitnr/package.nix
+++ b/pkgs/by-name/gi/gitnr/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitnr";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "reemus-dev";
     repo = "gitnr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rt82Pb//OAM20BtaT/n1grL4GTTsW2iBziSVn/OI78c=";
+    hash = "sha256-Bxr8NwUUDLHbAzGbS5S89StzXTZ88qa2TuO8zxYVkAg=";
   };
 
-  cargoHash = "sha256-ej5lFiTkynW9ZXRkZtnKqWxaqHETHtYfbLi1L1I4KiM=";
+  cargoHash = "sha256-cSvcVe1v9tRxXb4rm2Hfr0K5RhLjLgGPjdfc1VCh3co=";
 
   nativeBuildInputs = [
     pkg-config
