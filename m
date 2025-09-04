From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestro: 1.41.0 -> 2.0.2
Date: Thu, 04 Sep 2025 04:24:04 +0000
Message-ID: <440049.patch.0acfab6af37b@nixpkgs.nixlore.dev>
In-Reply-To: <440049@nixpkgs.nixlore.dev>
References: <440049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440049/commits/0acfab6af37b6c1f895fa99ce161f5a948bd5521
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
index d8b658ce1da4..1c2d07d929a9 100644
--- a/pkgs/by-name/ma/maestro/package.nix
+++ b/pkgs/by-name/ma/maestro/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maestro";
-  version = "1.41.0";
+  version = "2.0.2";
 
   src = fetchurl {
     url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${finalAttrs.version}/maestro.zip";
-    hash = "sha256-C4ei7tjBWU/lcsXynW1krzifS3Ix3d5xQXm7ywXw/gw=";
+    hash = "sha256-a6A7bwn3331A/cLrAvgCLYnK0Es54O7hG3lO+XV7Kiw=";
   };
 
   dontUnpack = true;
