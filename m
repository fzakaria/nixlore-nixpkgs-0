From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.71.0 -> 0.72.0
Date: Fri, 30 Oct 2026 11:25:44 +0000
Message-ID: <580794.c6521503454@nixpkgs.nixlore.dev>
In-Reply-To: <580794@nixpkgs.nixlore.dev>
References: <580794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580794#issuecomment-6521503454
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 580794 --tests`
Commit: [`de47081d106cf0473cb66d714d3da5ea2adbc025`](https://github.com/NixOS/nixpkgs/commit/de47081d106cf0473cb66d714d3da5ea2adbc025) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de47081d106cf0473cb66d714d3da5ea2adbc025..pull/580794/head))
Merge: [`66969ac055aa92e17d8446947dd4231283ce6574`](https://github.com/NixOS/nixpkgs/commit/66969ac055aa92e17d8446947dd4231283ce6574)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41047150625/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4p11iw4p7qf0bijvz78d6c73hc5iaqi5-nixpkgs-lib-tests \
  /nix/store/ypbhyrxpz6fxvskclj3vs91qavvi7sgf-difftastic-0.72.0 \
  /nix/store/jwhz31qg3pc1iq3xr41rhsczf8rmgrak-nix-unit-2.35.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4x8qdimyyyrg01p531hi5djl6dpcccl5-nix-unit-2.35.1 \
  /nix/store/cr388qkg86iakp5r0a7hfbjkf0ldgp3h-difftastic-0.72.0 \
  /nix/store/pikl9png82v5ywygbm08w1c514gkxigg-nixpkgs-lib-tests
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wgwdvlsdqfz60jpyzsp3mydrzxa0rav8-nix-unit-2.35.1 \
  /nix/store/harcsh4llmlv61iflk460c8k8n51rj3r-difftastic-0.72.0 \
  /nix/store/dcfdak2kja7w4kwk51bkllx3p5n92g4s-nixpkgs-lib-tests
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- difftastic
- nix-unit
- tests.lib-tests

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- difftastic
- nix-unit
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- difftastic
- nix-unit
- tests.lib-tests
