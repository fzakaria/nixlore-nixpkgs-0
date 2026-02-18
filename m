From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-whiskers: 2.5.1 -> 2.8.0
Date: Wed, 18 Feb 2026 01:40:16 +0000
Message-ID: <491572.patch.aec5dcf9f937@nixpkgs.nixlore.dev>
In-Reply-To: <491572@nixpkgs.nixlore.dev>
References: <491572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491572/commits/aec5dcf9f9375ea87134f54d4cb49b5383bebdec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-whiskers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
index d3ad5a0bca9f..7181bfdefc17 100644
--- a/pkgs/by-name/ca/catppuccin-whiskers/package.nix
+++ b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 let
-  version = "2.5.1";
+  version = "2.8.0";
 in
 rustPlatform.buildRustPackage {
   pname = "catppuccin-whiskers";
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage {
     owner = "catppuccin";
     repo = "whiskers";
     tag = "v${version}";
-    hash = "sha256-OLEXy9MCrPQu1KWICsYhe/ayVqxkYIFwyJoJhgiNDz4=";
+    hash = "sha256-pmUaedOR+yaScdo8APMXlMBpHc9rUOkUSmayXtFn5yo=";
   };
 
-  cargoHash = "sha256-CVg7kcOTRa8KfDwiJHQhTPQfK6g3jOMa4h/BCUo3ehw=";
+  cargoHash = "sha256-SaakNE2dbpkh5EPHdd7/GBFLV5YSLxTY6CHkMoR61U0=";
 
   meta = {
     homepage = "https://github.com/catppuccin/whiskers";
