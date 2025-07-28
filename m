From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] haskell.packages.ghc910.ghc-exactprint*: drop obsolete overrides
Date: Mon, 28 Jul 2025 23:02:02 +0000
Message-ID: <429212.patch.ea9e6a5eeeb3@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/ea9e6a5eeeb3b0c8bfa77a38f723aded0d8bcfce
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.10.x.nix      | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 83496e244308..0d361dcb803a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -83,17 +83,6 @@ in
   ormolu = doDistribute self.ormolu_0_7_7_0;
   stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
 
-  # A given major version of ghc-exactprint only supports one version of GHC.
-  ghc-exactprint = doDistribute self.ghc-exactprint_1_9_0_0;
-  ghc-exactprint_1_9_0_0 = addBuildDepends [
-    self.Diff
-    self.extra
-    self.ghc-paths
-    self.silently
-    self.syb
-    self.HUnit
-  ] super.ghc-exactprint_1_9_0_0;
-
   #
   # Jailbreaks
   #
