From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] top-level/release-haskell.nix: hlint, weeder build with 9.10.3
Date: Mon, 23 Feb 2026 22:20:12 +0000
Message-ID: <493468.patch.ea6599a9362f@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/ea6599a9362fb70809470712a2621706c772f679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index bb8e7d144fcd..1bccf108e705 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -538,7 +538,6 @@ let
       haskell-language-server = released;
       hoogle = released;
       hlint = lib.subtractLists [
-        compilerNames.ghc9103
         compilerNames.ghc9122
         compilerNames.ghc9123
       ] released;
@@ -567,7 +566,6 @@ let
         compilerNames.ghc967
       ];
       weeder = lib.subtractLists [
-        compilerNames.ghc9103
         compilerNames.ghc9122
         compilerNames.ghc9123
       ] released;
