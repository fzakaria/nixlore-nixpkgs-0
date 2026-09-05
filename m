From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Sat, 05 Sep 2026 14:07:34 +0000
Message-ID: <521260.c5552353283@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-5552353283
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strict blockers for a merge are currently:
- [ ] cachix (https://hydra.nixos.org/build/344467797), which needs
  - [ ] a new release to `hnix-store-core`, which includes https://github.com/haskell-nix/hnix-store/commit/2c65b890e9d7a41d1de795187836c7ad833a4e05 @sorki
  - [ ] `cachix-api` to switch from `memory` to `ram` @domenkozar
- [ ] `hledger-ui` (https://hydra.nixos.org/build/344288691), which probably just needs a jailbreak for `vty` @maralorn 
- [ ] `stack` (https://hydra.nixos.org/build/344288784) @NixOS/haskell
