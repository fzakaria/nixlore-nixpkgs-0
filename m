From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] top-level/release-haskell.nix: remove GHC 9.10.2 jobs
Date: Mon, 23 Feb 2026 22:20:11 +0000
Message-ID: <493468.patch.2ab2e2dc3229@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/2ab2e2dc3229513fa76ec2be507f4f5e5b966ceb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 69f212340c29..bb8e7d144fcd 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -66,7 +66,6 @@ let
     ghc948
     ghc967
     ghc984
-    ghc9102
     ghc9103
     ghc9122 # TODO(@sternenseemann): drop
     ghc9123
@@ -539,7 +538,6 @@ let
       haskell-language-server = released;
       hoogle = released;
       hlint = lib.subtractLists [
-        compilerNames.ghc9102
         compilerNames.ghc9103
         compilerNames.ghc9122
         compilerNames.ghc9123
@@ -569,7 +567,6 @@ let
         compilerNames.ghc967
       ];
       weeder = lib.subtractLists [
-        compilerNames.ghc9102
         compilerNames.ghc9103
         compilerNames.ghc9122
         compilerNames.ghc9123
