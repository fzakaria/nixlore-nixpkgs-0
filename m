From: "Joyuv" <givanilsonmariz7@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fallout2-ce: fix patch hash
Date: Sun, 03 Aug 2025 00:19:27 +0000
Message-ID: <430496.patch.bbc8067bcf93@nixpkgs.nixlore.dev>
In-Reply-To: <430496@nixpkgs.nixlore.dev>
References: <430496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430496/commits/bbc8067bcf93029fe1a9bb4cee7c66c8749a9957
X-GitHub-Login: Joyuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fallout-ce/fallout2-ce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/fallout-ce/fallout2-ce.nix b/pkgs/games/fallout-ce/fallout2-ce.nix
index a1b4f28b1971..396ffb1394dc 100644
--- a/pkgs/games/fallout-ce/fallout2-ce.nix
+++ b/pkgs/games/fallout-ce/fallout2-ce.nix
@@ -20,7 +20,7 @@ callPackage ./build.nix rec {
     # Fix case-sensitive filesystems issue when save/load games
     (fetchpatch2 {
       url = "https://github.com/alexbatalov/fallout2-ce/commit/d843a662b3ceaf01ac363e9abb4bfceb8b805c36.patch";
-      sha256 = "sha256-u4E9+DE6sGYikIGwKDmSBj3ErCfIo6YzIw2eMiqXw/E=";
+      sha256 = "sha256-r4sfl1JolWRNd2xcf4BMCxZw3tbN21UJW4TdyIbQzgs=";
     })
   ];
 
