From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] haskell.packages.ghc914.ghc-exactprint: 1.4.1.0 -> 1.4.3.0
Date: Sat, 21 Nov 2026 12:31:38 +0000
Message-ID: <591265.patch.be03cebd9db8@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/be03cebd9db8c8414038ef95e9f4ade425243e1b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.14.x.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index e83ec0f99b57..5617641f197b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -84,7 +84,7 @@ with haskellLib;
   # Version upgrades
   #
 
-  ghc-exactprint_1_14_1_0 = addBuildDepends [
+  ghc-exactprint_1_14_3_0 = addBuildDepends [
     # cabal2nix drops conditional block: impl (ghc >= 9.14)
     self.containers
     self.Diff
@@ -94,9 +94,9 @@ with haskellLib;
     self.silently
     self.syb
     self.HUnit
-  ] super.ghc-exactprint_1_14_1_0;
+  ] super.ghc-exactprint_1_14_3_0;
 
-  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_1_0;
+  ghc-exactprint = doDistribute self.ghc-exactprint_1_14_3_0;
   ghc-lib = doDistribute self.ghc-lib_9_14_1_20251220;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_14_1_20251220;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
