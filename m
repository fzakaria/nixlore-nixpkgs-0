From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deckcraft: 0.18.1 -> 0.20.0
Date: Thu, 03 Dec 2026 09:08:05 +0000
Message-ID: <597003.patch.e06ff4cc267d@nixpkgs.nixlore.dev>
In-Reply-To: <597003@nixpkgs.nixlore.dev>
References: <597003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597003/commits/e06ff4cc267d52df30f94e3b671f2cd2f0c35cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deckcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deckcraft/package.nix b/pkgs/by-name/de/deckcraft/package.nix
index cf3be5044d01..554362aeaeee 100644
--- a/pkgs/by-name/de/deckcraft/package.nix
+++ b/pkgs/by-name/de/deckcraft/package.nix
@@ -36,7 +36,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deckcraft";
-  version = "0.18.1";
+  version = "0.20.0";
 
   __structuredAttrs = true;
 
@@ -49,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "deckcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nNoZvhnGEFNmh780GtHoQ4jczs65laFRq7+bF4akXTg=";
+    hash = "sha256-VnxdvFL2BnUz8tuuaynazPCet/RxPgy+uAv4kXY5AGk=";
   };
 
-  cargoHash = "sha256-IReMe4glJWfNEoLYLcL1GiahvjUSM60oEV576ATNII0=";
+  cargoHash = "sha256-JpncnX153QBLRVOLgAA0dhv20Xtju5SVFFCi1pxdBRw=";
 
   cargoBuildFlags = [
     "--package=deckcraft"
