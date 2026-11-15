From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261108011013 -> 20261115005626
Date: Sun, 15 Nov 2026 07:30:28 +0000
Message-ID: <588500.patch.c27a2889dbcb@nixpkgs.nixlore.dev>
In-Reply-To: <588500@nixpkgs.nixlore.dev>
References: <588500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588500/commits/c27a2889dbcb7ab12f71cf71596a3c226041ecde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 96c9cc85d5a7..5e6c08f72da7 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261108011013";
+    version = "20261115005626";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-XlQD6X2u5Nxf1wXOmmTGVtEbRbKENP5M4AnW+Fdpokc=";
+      hash = "sha256-PW3PgnaLbPyD19PTRX4QW5ziauSe4i6JdjuD4JnP6/w=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     meta = {
