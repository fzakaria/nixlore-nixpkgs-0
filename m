From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apify-cli: 1.12.0 -> 1.14.0
Date: Wed, 25 Nov 2026 21:27:53 +0000
Message-ID: <593297.patch.d5e64fd85771@nixpkgs.nixlore.dev>
In-Reply-To: <593297@nixpkgs.nixlore.dev>
References: <593297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593297/commits/d5e64fd857719783a62c855d684b00015843e182
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c305bef713eb8a56c16f24f312c5b6ed84d194da)
---
 pkgs/by-name/ap/apify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apify-cli/package.nix b/pkgs/by-name/ap/apify-cli/package.nix
index b42cefc32d13..9b992b5c65ee 100644
--- a/pkgs/by-name/ap/apify-cli/package.nix
+++ b/pkgs/by-name/ap/apify-cli/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apify-cli";
-  version = "1.12.0";
+  version = "1.14.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "apify";
     repo = "apify-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T58AfsEd+YnWUpTeKMaFTRgGmQ72uI/hyyfjDZadgZM=";
+    hash = "sha256-XnOIcfN/vytf8i2m+OkbrIbqauC7gGpsRxEZk6F5Bn0=";
   };
 
   # The workspace also has the docs website, which the CLI does not need.
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-VhmLbNrtkdiCZev/TWFTG21s0jxIMkW12YGmgVrPE2k=";
+    hash = "sha256-w/yRCeRdqkNkmGAEe8O8naNCq95oSgJWtkceKZ8bHzU=";
   };
 
   nativeBuildInputs = [
