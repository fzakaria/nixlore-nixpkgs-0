From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagmo2: do not split outputs
Date: Sat, 17 Jan 2026 01:04:40 +0000
Message-ID: <480871.patch.e6d467133240@nixpkgs.nixlore.dev>
In-Reply-To: <480871@nixpkgs.nixlore.dev>
References: <480871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480871/commits/e6d467133240eb9fc809dcdcaca4390301a95ce9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix pagmo2_export.cmake include path mismatch.
See https://github.com/NixOS/nixpkgs/issues/480860.
---
 pkgs/by-name/pa/pagmo2/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pa/pagmo2/package.nix b/pkgs/by-name/pa/pagmo2/package.nix
index 04dd5b35123c..48e4c3247e63 100644
--- a/pkgs/by-name/pa/pagmo2/package.nix
+++ b/pkgs/by-name/pa/pagmo2/package.nix
@@ -22,11 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ido3e0hQLDEPT0AmsfAVTPlGbWe5QBkxgRO6Fg1wp/c=";
   };
 
-  outputs = [
-    "out"
-    "dev"
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
