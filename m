From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] top-level/release-haskell.nix: add jobs for GHC-9.14.2-rc1
Date: Sun, 17 May 2026 14:02:56 +0000
Message-ID: <521260.patch.5d1e56440532@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/5d1e5644053247fa2eb2ace5da3214b0018ae2cd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d930e5c6e7cd..0b4783a45ec9 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -69,6 +69,7 @@ let
     ghc9103
     ghc9125
     ghc9141
+    ghc9142
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
@@ -529,14 +530,17 @@ let
         # time < 1.13 conflicts with time == 1.14.* || == 1.15.*
         compilerNames.ghc9125
         compilerNames.ghc9141
+        compilerNames.ghc9142
       ] released;
       Cabal_3_12_1_0 = lib.subtractLists [
         # time < 1.15 conflicts with time == 1.15.*
         compilerNames.ghc9141
+        compilerNames.ghc9142
       ] released;
       Cabal_3_14_2_0 = lib.subtractLists [
         # time < 1.15 conflicts with time == 1.15.*
         compilerNames.ghc9141
+        compilerNames.ghc9142
       ] released;
       Cabal_3_16_1_0 = released;
       cabal2nix = released;
@@ -564,6 +568,7 @@ let
         # https://github.com/ndmitchell/hlint/issues/1672
         # https://github.com/ndmitchell/hlint/pull/1673
         compilerNames.ghc9141
+        compilerNames.ghc9142
       ] released;
       hpack = released;
       hsdns = released;
@@ -580,6 +585,7 @@ let
       ghc-tags = lib.subtractLists [
         # https://github.com/arybczak/ghc-tags/pull/31
         compilerNames.ghc9141
+        compilerNames.ghc9142
       ] released;
       hashable = released;
       primitive = released;
@@ -596,6 +602,7 @@ let
         # Currently (2026-08-13) blocked on
         # https://github.com/kcsongor/generic-lens/issues/174
         compilerNames.ghc9141
+        compilerNames.ghc9142
       ] released;
 
       # MicroHs core packages
