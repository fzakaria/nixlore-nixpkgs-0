From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] haskellPackages.*: drop dalpd as maintainer
Date: Tue, 18 Aug 2026 08:31:43 +0000
Message-ID: <553837.patch.93cb8fb139cc@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/93cb8fb139cc3f771f8419c10514f96e7599a730
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4237009ab6f3..452a9511ba83 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -206,11 +206,6 @@ package-maintainers:
     - termonad
   centromere:
     - nfc
-  dalpd:
-    - dhall-lsp-server
-    - ghc-vis
-    - patat
-    - svgcairo
   danielrolls:
     - aws-spend-summary
     - byte-count-reader
