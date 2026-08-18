From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] haskellPackages.*: drop nomeata as maintainer
Date: Tue, 18 Aug 2026 08:31:40 +0000
Message-ID: <553837.patch.2c5eb8563139@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/2c5eb856313965457ed5ba8cfc325ea46640caec
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index abb053f3af4a..24cb73c665d3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -385,11 +385,6 @@ package-maintainers:
     - agda2hs
     - irc-client
     - shake
-  nomeata:
-    - cabal-plan-bounds
-    - lhs2tex
-    - rec-def
-    - tasty-expected-failure
   peti:
     - cabal2spec
     - funcmp
