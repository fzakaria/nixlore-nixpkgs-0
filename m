From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.singletons-base: update patch URL
Date: Mon, 23 Nov 2026 10:34:06 +0000
Message-ID: <592060.patch.26ab5f71f755@nixpkgs.nixlore.dev>
In-Reply-To: <592060@nixpkgs.nixlore.dev>
References: <592060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592060/commits/26ab5f71f7552514636dd7b0c35319a45ebf1612
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit was merged with rebase strategy.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0d457941ea6a..35a18d2fe08f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3116,7 +3116,7 @@ with haskellLib;
   singletons-base = appendPatches [
     (pkgs.fetchpatch {
       name = "singletons-base-absolute-package-db-path.patch";
-      url = "https://github.com/goldfirere/singletons/commit/7c0f6e2253824d1dcc2dfcea12bfec22e9cd68d2.patch";
+      url = "https://github.com/goldfirere/singletons/commit/66e04b19e14dc173b1017ca5930f49d2e1f06a5f.patch";
       hash = "sha256-IzBvCK+yJhGR6ISm+GAAhYrSPZlRplkmkqx50RzOFJw=";
       relative = "singletons-base";
       excludes = [ "CHANGES.md" ];
