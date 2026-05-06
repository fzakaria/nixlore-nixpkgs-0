From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-nestopia: 0-unstable-2026-03-03 -> 0-unstable-2026-05-31
Date: Wed, 06 May 2026 10:52:11 +0000
Message-ID: <517266.patch.f25ca45fd153@nixpkgs.nixlore.dev>
In-Reply-To: <517266@nixpkgs.nixlore.dev>
References: <517266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517266/commits/f25ca45fd153d75cde78586102ef9751f277045a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-nestopia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-nestopia/package.nix b/pkgs/by-name/hi/highscore-nestopia/package.nix
index 7bf2dfc936a6..6b7723cc68f9 100644
--- a/pkgs/by-name/hi/highscore-nestopia/package.nix
+++ b/pkgs/by-name/hi/highscore-nestopia/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-nestopia";
-  version = "0-unstable-2026-03-03";
+  version = "0-unstable-2026-05-31";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "nestopia";
-    rev = "0ef62709df9ff3af8729c9d7dc257d8fbc2cd48c";
-    hash = "sha256-DRA1l5wV/jZhbFni5ZXD6agObt+XZYrPIbgkzSgUGEo=";
+    rev = "ef344470ab045b3ab94c91b287ecc647df0e60f7";
+    hash = "sha256-70aaHudrB72k87jOtIt+mJ27cUOqcrYIJ9PFT57xPdw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
