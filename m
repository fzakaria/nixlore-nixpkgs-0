From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261021011254 -> 20261108011013
Date: Mon, 09 Nov 2026 02:10:09 +0000
Message-ID: <585223.patch.76255260ab15@nixpkgs.nixlore.dev>
In-Reply-To: <585223@nixpkgs.nixlore.dev>
References: <585223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585223/commits/76255260ab1541dac2ed3c243ab35ee6a252e019
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v2fly/domain-list-community/compare/20261021011254...20261108011013
---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 26b1cd7f9c47..96c9cc85d5a7 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,14 +9,14 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261021011254";
+    version = "20261108011013";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-gkwielB8xTJWT6LWDOLYdB8u7TErU0TChORF1HCf7vE=";
+      hash = "sha256-XlQD6X2u5Nxf1wXOmmTGVtEbRbKENP5M4AnW+Fdpokc=";
     };
-    vendorHash = "sha256-GwZTwdgAMGgsrpCzrqbaRjZEeDUPSHRwXHDaKDCu3Fw=";
+    vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     meta = {
       description = "Community managed domain list";
       homepage = "https://github.com/v2fly/domain-list-community";
