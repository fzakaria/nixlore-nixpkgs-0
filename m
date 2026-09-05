From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] haskellPackages: remove some references to "LTS"
Date: Sat, 05 Sep 2026 16:27:42 +0000
Message-ID: <560252.patch.4479c174f35b@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/4479c174f35b5ff20442ace593881e9bf76cbd20
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use Nightly now, but the case still stands.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 35d82a4279f3..58947bc19626 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -27,7 +27,7 @@
 default-package-overrides:
   - chs-cabal == 0.1.1.2 # matches Cabal 3.12 (GHC 9.10)
   - clash-lib-hedgehog < 1.9 # needs to match clash-lib from Stackage
-  # 2025-12-26: Needs to match egison-pattern-src from Stackage LTS
+  # 2025-12-26: Needs to match egison-pattern-src from Stackage
   - egison-pattern-src-th-mode < 0.2.2
   # 2026-06-29: needs to match futhark-0.26.3
   - futhark-manifest == 1.8.0.0
@@ -47,7 +47,7 @@ default-package-overrides:
   # liquidhaskell(-boot) support one GHC at a time, so we choose the one matching the current GHC (9.10)
   - liquidhaskell == 0.9.10.*
   - liquidhaskell-boot == 0.9.10.*
-  # Needs to match microlens == 0.4.* in Stackage LTS 24
+  # Needs to match microlens == 0.4.* in Stackage
   - microlens-pro < 0.2.0.4
   # We currently use pandoc-crossref with a patch to revert it to pandoc == 3.7.*,
   # this no longer works with later versions.
