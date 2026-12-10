From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261205032744 -> 20261210040053
Date: Thu, 10 Dec 2026 08:31:10 +0000
Message-ID: <600233.patch.146c3e5d2557@nixpkgs.nixlore.dev>
In-Reply-To: <600233@nixpkgs.nixlore.dev>
References: <600233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600233/commits/146c3e5d2557a29a1796b11f67bc881225b4cd41
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v2fly/domain-list-community/compare/20261205032744...20261210040053
---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index c6f6e56a8458..b56925c596bf 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261205032744";
+    version = "20261210040053";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-IqxBAi5CkVnYrEoBo3q611r1u5lAy7yrREq1iZ/ur30=";
+      hash = "sha256-4bMrM9v4KIKomkNFwGM5JoJGdKB/8/X+Kb2eM6MMv2I=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     __structuredAttrs = true;
