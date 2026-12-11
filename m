From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-generic: 2.0.3 -> 3.0.0
Date: Fri, 11 Dec 2026 11:14:17 +0000
Message-ID: <600733.patch.6177fa3a88a7@nixpkgs.nixlore.dev>
In-Reply-To: <600733@nixpkgs.nixlore.dev>
References: <600733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600733/commits/6177fa3a88a764624e6cbcc4544ffc25ef97c4d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
index 4566a19c738c..559e45768a53 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-generic";
-  version = "2.0.3";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "lamco-admin";
     repo = "xdg-desktop-portal-generic";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zcJunPOQ44UPsJ82IJi0nK07kZurHpazq5+OBGsd9Bw=";
+    hash = "sha256-tCIO1sT3m8zLWPtj12wJPC7aj5bqOcOUhdG928mXEBs=";
   };
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
   '';
 
-  cargoHash = "sha256-QK9UGErz4SZpylnWMKVMCMbbi4KWBIbwIw5TO0NcCYM=";
+  cargoHash = "sha256-+FTRoMmZDDuBoq5h8hnUSUx36UmlIcH1C1fggS/RhlI=";
 
   nativeBuildInputs = [
     pkg-config
