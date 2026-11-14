From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] haskell.packages.ghc914.fourmolu: 0.20.1.0 -> 0.21.0.0
Date: Sat, 14 Nov 2026 13:26:30 +0000
Message-ID: <588173.patch.09639c323b15@nixpkgs.nixlore.dev>
In-Reply-To: <588173@nixpkgs.nixlore.dev>
References: <588173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588173/commits/09639c323b15127422f7d2de54eb8fb320fd8f1e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index c669ea85cc25..e83ec0f99b57 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -102,7 +102,7 @@ with haskellLib;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
 
   ormolu = doDistribute self.ormolu_0_9_0_0;
-  fourmolu = doDistribute self.fourmolu_0_20_1_0;
+  fourmolu = doDistribute self.fourmolu_0_21_0_0;
 
   inherit
     (
