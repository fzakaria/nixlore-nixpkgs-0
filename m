From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmage: 1.4.62-dev_2026-10-03_20-47 -> 1.4.63-dev_2026-10-31_09-42
Date: Tue, 10 Nov 2026 21:04:35 +0000
Message-ID: <586398.patch.8421488a1904@nixpkgs.nixlore.dev>
In-Reply-To: <586398@nixpkgs.nixlore.dev>
References: <586398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586398/commits/8421488a1904121c12de6a900e196587781f3e6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 2777eb52211c..92b0e7057f19 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmage";
-  version = "1.4.62-dev_2026-10-03_20-47";
+  version = "1.4.63-dev_2026-10-31_09-42";
 
   src = fetchurl {
     url = "https://github.com/magefree/mage/releases/download/${finalAttrs.passthru.tag}/mage-full_${finalAttrs.version}.zip";
-    hash = "sha256-0lYlGuQRVWOCM8LLIKf+yC8/Lep6Rol2aRZkxV41exY=";
+    hash = "sha256-9I5polg3IIAKtqRHRY7ec73tXLIZBbDZZYpgUqtDkIo=";
   };
 
   preferLocalBuild = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    tag = "xmage_1.4.62V1";
+    tag = "xmage_1.4.63V1";
     updateScript = ./update.sh;
   };
 
