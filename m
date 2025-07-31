From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] haskell.packages.ghc.910.ghc-lib{,-parser,-parser-ex}: 9.10.2.20250515 -> 9.12.2.20250421
Date: Thu, 31 Jul 2025 10:49:09 +0000
Message-ID: <429810.patch.4b07a218e80b@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/4b07a218e80b2794d8ab48064554ba61e0d69b53
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes the build for ghc-syntax-highlighter, which fixes the build for mmark-ext
---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 6a5a0b61cf5b..8e9d4b882850 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -76,10 +76,6 @@ in
   # Upgrade to accommodate new core library versions, where the authors have
   # already made the relevant changes.
   fourmolu = doDistribute self.fourmolu_0_16_0_0;
-  # https://github.com/digital-asset/ghc-lib/issues/600
-  ghc-lib = doDistribute self.ghc-lib_9_10_2_20250515;
-  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250515;
-  ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
   ormolu = doDistribute self.ormolu_0_7_7_0;
   stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
 
