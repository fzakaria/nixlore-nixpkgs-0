From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261115005626 -> 20261125093047
Date: Thu, 26 Nov 2026 19:12:01 +0000
Message-ID: <593772.patch.ba2a493ad9fb@nixpkgs.nixlore.dev>
In-Reply-To: <593772@nixpkgs.nixlore.dev>
References: <593772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593772/commits/ba2a493ad9fb1343b82016b1b9713c06cf501939
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 5e6c08f72da7..8f0e1d464481 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261115005626";
+    version = "20261125093047";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-PW3PgnaLbPyD19PTRX4QW5ziauSe4i6JdjuD4JnP6/w=";
+      hash = "sha256-zyyA5CS67VxFjqvvPhQzk/D+S8sFTAE1xFxWvoLDA3E=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     meta = {
