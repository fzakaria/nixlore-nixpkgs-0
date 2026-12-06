From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261202041647 -> 20261205032744
Date: Sun, 06 Dec 2026 21:17:40 +0000
Message-ID: <598463.patch.46ed73c90455@nixpkgs.nixlore.dev>
In-Reply-To: <598463@nixpkgs.nixlore.dev>
References: <598463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598463/commits/46ed73c90455bbc47a4b9999d4af9ec47a66d265
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 04b7b172b8e4..c6f6e56a8458 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261202041647";
+    version = "20261205032744";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-co1ntvRwcyARLK3Jh2GonME+fDE+mzZnYKnVnDMm9qs=";
+      hash = "sha256-IqxBAi5CkVnYrEoBo3q611r1u5lAy7yrREq1iZ/ur30=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     __structuredAttrs = true;
