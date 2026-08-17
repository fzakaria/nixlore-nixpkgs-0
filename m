From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] putty: 0.84 -> 0.85
Date: Mon, 17 Aug 2026 00:37:52 +0000
Message-ID: <553481.patch.6d1046e6b053@nixpkgs.nixlore.dev>
In-Reply-To: <553481@nixpkgs.nixlore.dev>
References: <553481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553481/commits/6d1046e6b053fd096d7b0a563f0b43eefc869dd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/putty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/putty/package.nix b/pkgs/by-name/pu/putty/package.nix
index b16fe3a027ab..e202377eeb8d 100644
--- a/pkgs/by-name/pu/putty/package.nix
+++ b/pkgs/by-name/pu/putty/package.nix
@@ -17,7 +17,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.84";
+  version = "0.85";
   pname = "putty";
 
   src = fetchurl {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://the.earth.li/~sgtatham/putty/${finalAttrs.version}/putty-${finalAttrs.version}.tar.gz"
       "ftp://ftp.wayne.edu/putty/putty-website-mirror/${finalAttrs.version}/putty-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-BgV4Yq4Zjx29IZ0MdJMIDVn2BhlLtQVsVJ40KqAbaf4=";
+    hash = "sha256-E/1NspNtA7c4Eqe8wqZY5N0pzHdqVsNnCn/G8aDuivg=";
   };
 
   strictDeps = true;
