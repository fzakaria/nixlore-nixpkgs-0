From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-12-01 -> 0-unstable-2025-12-08
Date: Fri, 12 Dec 2025 14:11:50 +0000
Message-ID: <470159.patch.3d1b816f040e@nixpkgs.nixlore.dev>
In-Reply-To: <470159@nixpkgs.nixlore.dev>
References: <470159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470159/commits/3d1b816f040e9d3d8842403b5ab0adb36b92f97a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index f7199744612f..6117a91ea3b2 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-12-01";
+  version = "0-unstable-2025-12-08";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "845679e472b40f092d574d1bcb71e9e95d3366da";
-    hash = "sha256-6aB6sBDh/0XGLK3M206oxCTBPqy+AbDJL4DrvNbSFU4=";
+    rev = "06961da4b03abff051c4abff32eeb6356894809e";
+    hash = "sha256-UJC1TBGga52/d1uRkZzCJtNcivql7zjGEUP7mav56wk=";
     fetchSubmodules = true;
   };
 
