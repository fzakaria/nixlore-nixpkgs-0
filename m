From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.3.9 -> 1.4.2
Date: Thu, 07 Aug 2025 23:17:49 +0000
Message-ID: <431879.c3166109449@nixpkgs.nixlore.dev>
In-Reply-To: <431879@nixpkgs.nixlore.dev>
References: <431879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431879#issuecomment-3166109449
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431879`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16817817553

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431879-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/4sf7p2g3lxrbhhpdbmcfmhdkxcipxhii-cursor-1.4.2 \
  /nix/store/i07dvr1h7aj58c1hxy7vq3idf6zs5bka-cursor-1.4.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431879-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/nn4qfxj5x6lgnfkkfn17n0yzii0qfhgc-cursor-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431879-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/58lpfj4y6xgqghngysd4yh90iys8mfq8-cursor-1.4.2
```
---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- code-cursor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- code-cursor
