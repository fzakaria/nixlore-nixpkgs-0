From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] configuration-ghc-9.14.x.nix: fix GHC version in hlint comment
Date: Sat, 21 Nov 2026 12:31:50 +0000
Message-ID: <591265.patch.621e03322bf9@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/621e03322bf9e80494d5fd4a44864a48815c9b7f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 9376952246c3..bd4af1123fa8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -165,7 +165,7 @@ with haskellLib;
           Cabal-syntax = lself.Cabal-syntax_3_16_1_0;
           Cabal = lself.Cabal_3_16_1_0;
           cabal-install = lself.cabal-install_3_16_1_0;
-          # hlint does not support GHC 3.14, yet:
+          # hlint does not support GHC 9.14, yet:
           # https://github.com/ndmitchell/hlint/issues/1672
           apply-refact = null;
           hlint = null;
