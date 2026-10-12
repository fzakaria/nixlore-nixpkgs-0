From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: 1.18.6 -> 1.18.7
Date: Mon, 12 Oct 2026 10:08:18 +0000
Message-ID: <573138.patch.31c54728bca3@nixpkgs.nixlore.dev>
In-Reply-To: <573138@nixpkgs.nixlore.dev>
References: <573138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573138/commits/31c54728bca31cf4a84284fbe3ef6c5a64a931b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maptool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
index 390cb0ee17ed..7d4dcbec66bb 100644
--- a/pkgs/by-name/ma/maptool/package.nix
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -13,11 +13,11 @@
 }:
 let
   pname = "maptool";
-  version = "1.18.6";
+  version = "1.18.7";
   repoBase = "https://github.com/RPTools/maptool";
   src = fetchurl {
     url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-QSJjXgzjoKIwTvIx6iWCHjleJTAAI7qnbcxZb8sygxY=";
+    hash = "sha256-XJnSShnfrseJsKNT8X0R+qoojOUdjf1MCXRFXpL21rU=";
   };
 
   meta = {
