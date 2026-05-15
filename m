From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ionic-cli: regenerate lockfile
Date: Fri, 15 May 2026 01:30:41 +0000
Message-ID: <520284.c4456089729@nixpkgs.nixlore.dev>
In-Reply-To: <520284@nixpkgs.nixlore.dev>
References: <520284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520284#issuecomment-4456089729
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520284`
Commit: [`e2d6275c41d2ae964a7fd1952751f7d64bb455fc`](https://github.com/NixOS/nixpkgs/commit/e2d6275c41d2ae964a7fd1952751f7d64bb455fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2d6275c41d2ae964a7fd1952751f7d64bb455fc..pull/520284/head))
Merge: [`20b74ab4421a7d7bd449abcdccf5b41dc36ac6fa`](https://github.com/NixOS/nixpkgs/commit/20b74ab4421a7d7bd449abcdccf5b41dc36ac6fa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25894958972

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520284-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wjxc4k4n7bsdrb6f1x57fvm9nna6h1sj-ionic-cli-7.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520284-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v7v747ckl2qv3gwxqk34gk8hhhgffhh8-ionic-cli-7.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520284-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kzms6xvk49sl3i863vn5hdq8qfl0x52n-ionic-cli-7.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520284-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0b1hsvcpng15k4j3rph69b8c1j1lqv9i-ionic-cli-7.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ionic-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ionic-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ionic-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ionic-cli
