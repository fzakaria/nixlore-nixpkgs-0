From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] haskellPackages: stackage LTS 24.38 -> Nightly 2026-05-16 / ghc: 9.10 -> 9.12
Date: Sun, 17 May 2026 12:12:09 +0000
Message-ID: <521235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521235
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps Stackage to latest Nightly and updates the default GHC version to 9.12. Includes changes required to Eval and to run cabal2nix-unstable on the branch again.

Did not push to `haskell-updates` directly to have a PR to reference later / look at the diff. Will still merge immediately, so that I can start a hydra run on haskell-updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521235
base-commit: 2e0690adfb8c266fb5466e40c4b74ce66ac7cbc0
