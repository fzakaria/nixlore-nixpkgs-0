From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: 1.18.8 -> 1.18.9
Date: Sat, 28 Nov 2026 15:18:46 +0000
Message-ID: <594604.patch.f15e52b6d621@nixpkgs.nixlore.dev>
In-Reply-To: <594604@nixpkgs.nixlore.dev>
References: <594604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594604/commits/f15e52b6d6213b1283ba4c42d0ff0c92b9427b09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maptool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
index c46ac2b07305..b6782279b86d 100644
--- a/pkgs/by-name/ma/maptool/package.nix
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -12,11 +12,11 @@
 }:
 let
   pname = "maptool";
-  version = "1.18.8";
+  version = "1.18.9";
   repoBase = "https://github.com/RPTools/maptool";
   src = fetchurl {
     url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-2Hg6ISjjV+wt5VA2qmB+4ZsYEOJVv2DlDAtM6qsnLtY=";
+    hash = "sha256-k7M2m1y+8zPzf3mrong8JCBv4S8B7PRz1lE5bu/ebk8=";
   };
 
   meta = {
