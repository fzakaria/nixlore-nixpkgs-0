From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] haskell.packages.ghc914: 9.14.1 -> 9.14.1.20260728
Date: Sun, 17 May 2026 14:02:41 +0000
Message-ID: <521260.patch.36a316ea88c0@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/36a316ea88c0a2248bd79fd8c0a5c0503bf9a79e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to more easily verifiy that everything is in order
with the RC. Should probably be reverted before this change reaches
master.
---
 pkgs/top-level/haskell-packages.nix | 2 +-
 pkgs/top-level/release-haskell.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 13f57858064a..c860c0d7267b 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -67,7 +67,7 @@ let
     ghc98 = sets.ghc984;
     ghc910 = sets.ghc9103;
     ghc912 = sets.ghc9125;
-    ghc914 = sets.ghc9141;
+    ghc914 = sets.ghc9142;
 
     microhs_0_15 = sets.microhs_0_15_4_0;
     microhs = sets.microhs_0_15;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index cccba38acc8f..3613f3045027 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -547,7 +547,7 @@ let
         compilerNames.ghc910
       ];
       haskell-debugger = [
-        compilerNames.ghc9141
+        compilerNames.ghc9142
       ];
       haskell-language-server = released;
       hoogle = released;
@@ -567,7 +567,7 @@ let
       hashable = released;
       primitive = released;
       scrod = [
-        compilerNames.ghc9141
+        compilerNames.ghc9142
       ];
       semaphore-compat = [
         # Compiler < 9.8 don't have the semaphore-compat core package, but
