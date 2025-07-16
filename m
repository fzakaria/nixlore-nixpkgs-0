From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.Agda: set `mainProgram`
Date: Wed, 16 Jul 2025 16:26:02 +0000
Message-ID: <425829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425829
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set Agda's `mainProgram` to `agda`. It's not set by default because there is more than one executable (https://github.com/NixOS/cabal2nix/blob/e9e2ebd9ab5c89c6cd55dd2c568dd46086f2addb/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal.hs#L150-L156).

This rebuilds Agda because of the `NIX_MAIN_PROGRAM` environment variable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425829
base-commit: 173815a6314313838fa248fdc193d1f0acd85e3c
