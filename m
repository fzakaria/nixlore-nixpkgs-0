From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] top-level/release-haskell.nix: prefer ghc9125 over ghc9123
Date: Tue, 23 Jun 2026 21:36:35 +0000
Message-ID: <534745.patch.68f69e8b058c@nixpkgs.nixlore.dev>
In-Reply-To: <534745@nixpkgs.nixlore.dev>
References: <534745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534745/commits/68f69e8b058cba213541e2af1d76b07372b6ef8c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 7b463604a512..7ddd9cdeed88 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -67,7 +67,7 @@ let
     ghc967
     ghc984
     ghc9103
-    ghc9123
+    ghc9125
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
@@ -529,7 +529,7 @@ let
       ] released;
       Cabal_3_10_3_0 = lib.subtractLists [
         # time < 1.13 conflicts with time == 1.14.*
-        compilerNames.ghc9123
+        compilerNames.ghc9125
       ] released;
       Cabal_3_12_1_0 = released;
       Cabal_3_14_2_0 = released;
@@ -555,7 +555,7 @@ let
       haskell-language-server = released;
       hoogle = released;
       hlint = lib.subtractLists [
-        compilerNames.ghc9123
+        compilerNames.ghc9125
       ] released;
       hpack = released;
       hsdns = released;
@@ -568,10 +568,10 @@ let
       ghc-lib-parser = released;
       ghc-lib-parser-ex = released;
       ghc-source-gen = lib.subtractLists [
-        compilerNames.ghc9123
+        compilerNames.ghc9125
       ] released;
       ghc-tags = lib.subtractLists [
-        compilerNames.ghc9123
+        compilerNames.ghc9125
       ] released;
       hashable = released;
       primitive = released;
@@ -584,7 +584,7 @@ let
         compilerNames.ghc967
       ];
       weeder = lib.subtractLists [
-        compilerNames.ghc9123
+        compilerNames.ghc9125
       ] released;
 
       # MicroHs core packages
