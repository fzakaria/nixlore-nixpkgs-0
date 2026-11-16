From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: 1.18.7 -> 1.18.8
Date: Mon, 16 Nov 2026 23:31:11 +0000
Message-ID: <589232.patch.df7762c8b20e@nixpkgs.nixlore.dev>
In-Reply-To: <589232@nixpkgs.nixlore.dev>
References: <589232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589232/commits/df7762c8b20ef55b99d7289564215363c2add15a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maptool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
index 091cd5c02b2a..c46ac2b07305 100644
--- a/pkgs/by-name/ma/maptool/package.nix
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -12,11 +12,11 @@
 }:
 let
   pname = "maptool";
-  version = "1.18.7";
+  version = "1.18.8";
   repoBase = "https://github.com/RPTools/maptool";
   src = fetchurl {
     url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-XJnSShnfrseJsKNT8X0R+qoojOUdjf1MCXRFXpL21rU=";
+    hash = "sha256-2Hg6ISjjV+wt5VA2qmB+4ZsYEOJVv2DlDAtM6qsnLtY=";
   };
 
   meta = {
