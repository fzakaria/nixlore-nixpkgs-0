From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261125093047 -> 20261202041647
Date: Wed, 02 Dec 2026 08:38:17 +0000
Message-ID: <596492.patch.6baa5eff7f14@nixpkgs.nixlore.dev>
In-Reply-To: <596492@nixpkgs.nixlore.dev>
References: <596492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596492/commits/6baa5eff7f148d0adbca761a6265bd3fc2e1aa88
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v2fly/domain-list-community/compare/20261125093047...20261202041647
---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 8f0e1d464481..c36db95b9a25 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261125093047";
+    version = "20261202041647";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-zyyA5CS67VxFjqvvPhQzk/D+S8sFTAE1xFxWvoLDA3E=";
+      hash = "sha256-co1ntvRwcyARLK3Jh2GonME+fDE+mzZnYKnVnDMm9qs=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     meta = {
