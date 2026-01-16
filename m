From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-bsnes: 0-unstable-2026-01-06 -> 0-unstable-2026-01-12
Date: Fri, 16 Jan 2026 19:07:19 +0000
Message-ID: <480787.patch.9f84584bfe2d@nixpkgs.nixlore.dev>
In-Reply-To: <480787@nixpkgs.nixlore.dev>
References: <480787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480787/commits/9f84584bfe2daf0c8cda22c0081a7bc3185270d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-bsnes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-bsnes/package.nix b/pkgs/by-name/hi/highscore-bsnes/package.nix
index 55e817beec8a..4b28c7750b89 100644
--- a/pkgs/by-name/hi/highscore-bsnes/package.nix
+++ b/pkgs/by-name/hi/highscore-bsnes/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-bsnes";
-  version = "0-unstable-2026-01-06";
+  version = "0-unstable-2026-01-12";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "bsnes";
-    rev = "7e26b2970c95404ef9a95bed6e509c8923f2815d";
-    hash = "sha256-mOJPhhHqVrYIHYUZ7z1fA8AD6yjWcnUxecMorsaPvFg=";
+    rev = "e5f6eb18035be8a9c57ff0119c44852b89e55248";
+    hash = "sha256-J2ZPUhDc5oyh+47LTP9a+R4FpSXcbR3Oe/CH77XC4t0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bsnes";
