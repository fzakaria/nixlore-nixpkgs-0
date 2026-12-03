From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgt-puzzles: 20260923.616da16 -> 20261129.8291b01
Date: Thu, 03 Dec 2026 12:45:08 +0000
Message-ID: <597048.patch.6966b7b03dca@nixpkgs.nixlore.dev>
In-Reply-To: <597048@nixpkgs.nixlore.dev>
References: <597048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597048/commits/6966b7b03dcaf62caa08c8c8fd12a680d3478ef0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgt-puzzles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sg/sgt-puzzles/package.nix b/pkgs/by-name/sg/sgt-puzzles/package.nix
index ef0d4d377068..dd19f64e5ab1 100644
--- a/pkgs/by-name/sg/sgt-puzzles/package.nix
+++ b/pkgs/by-name/sg/sgt-puzzles/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sgt-puzzles";
-  version = "20260923.616da16";
+  version = "20261129.8291b01";
 
   src = fetchurl {
     url = "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${finalAttrs.version}.tar.gz";
-    hash = "sha256-zEGcgGC04ivjmKoD4wZR+84Ubu5RBkXDA/tvXxt3t44=";
+    hash = "sha256-ZpK9Lwickqf6kSxcbeMqWV0g6v5CLMEw8CfANJGSt+E=";
   };
 
   sgt-puzzles-menu = fetchurl {
