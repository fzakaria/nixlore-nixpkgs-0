From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-nestopia: 0-unstable-2026-05-31 -> 0-unstable-2026-06-27
Date: Fri, 19 Jun 2026 16:45:45 +0000
Message-ID: <533348.patch.5cc2a74ccd52@nixpkgs.nixlore.dev>
In-Reply-To: <533348@nixpkgs.nixlore.dev>
References: <533348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533348/commits/5cc2a74ccd522794f2f99e5a754ac8cb506fe0f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-nestopia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-nestopia/package.nix b/pkgs/by-name/hi/highscore-nestopia/package.nix
index 6b7723cc68f9..97e33eae4054 100644
--- a/pkgs/by-name/hi/highscore-nestopia/package.nix
+++ b/pkgs/by-name/hi/highscore-nestopia/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-nestopia";
-  version = "0-unstable-2026-05-31";
+  version = "0-unstable-2026-06-27";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "nestopia";
-    rev = "ef344470ab045b3ab94c91b287ecc647df0e60f7";
-    hash = "sha256-70aaHudrB72k87jOtIt+mJ27cUOqcrYIJ9PFT57xPdw=";
+    rev = "d70abf78a172d6c8bf309d2fbae7607d66a9d02b";
+    hash = "sha256-JtZAaPYz+G+6R8THqyqN3zeRDHoO6qWwFbcQO7EugZw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
