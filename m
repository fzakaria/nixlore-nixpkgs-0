From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wipeout-rewrite: 0-unstable-2026-08-09 -> 0-unstable-2026-09-27
Date: Mon, 05 Oct 2026 06:07:02 +0000
Message-ID: <570396.patch.298800574585@nixpkgs.nixlore.dev>
In-Reply-To: <570396@nixpkgs.nixlore.dev>
References: <570396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570396/commits/29880057458544f08f89275b53121f596c9436bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
index 47dc3cbb9a92..0c6f26500d72 100644
--- a/pkgs/by-name/wi/wipeout-rewrite/package.nix
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wipeout-rewrite";
-  version = "0-unstable-2026-08-09";
+  version = "0-unstable-2026-09-27";
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "wipeout-rewrite";
-    rev = "d48f01c8f00e7f4820a9c2ead0dedd4fb33427d3";
-    hash = "sha256-X14rixCUJCQYxeLRpnSb3xWslwcwxoyLtYu1YH3O7WY=";
+    rev = "b425ecb3b3250e4fdcb4462b72c3fb9679a1eb59";
+    hash = "sha256-blgb50CwrYh7Dcc3THv0lNvsr+LYH38cOVJS/ZjhHRM=";
   };
 
   postPatch =
