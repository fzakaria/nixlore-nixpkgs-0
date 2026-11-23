From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmage: 1.4.63-dev_2026-10-31_09-42 -> 1.4.63-dev_2026-11-17_18-06
Date: Mon, 23 Nov 2026 03:50:57 +0000
Message-ID: <591957.patch.2e9a05c5343e@nixpkgs.nixlore.dev>
In-Reply-To: <591957@nixpkgs.nixlore.dev>
References: <591957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591957/commits/2e9a05c5343e5255bffc8f50d8b2ee21290e74c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 92b0e7057f19..4eccc93648c1 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmage";
-  version = "1.4.63-dev_2026-10-31_09-42";
+  version = "1.4.63-dev_2026-11-17_18-06";
 
   src = fetchurl {
     url = "https://github.com/magefree/mage/releases/download/${finalAttrs.passthru.tag}/mage-full_${finalAttrs.version}.zip";
-    hash = "sha256-9I5polg3IIAKtqRHRY7ec73tXLIZBbDZZYpgUqtDkIo=";
+    hash = "sha256-tvXRgqr9QOUx4FZHoVJFRW/55+PV72hM2UavOXFQ8ZE=";
   };
 
   preferLocalBuild = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    tag = "xmage_1.4.63V1";
+    tag = "xmage_1.4.63V2";
     updateScript = ./update.sh;
   };
 
