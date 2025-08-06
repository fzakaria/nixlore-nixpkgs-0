From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.3.8 -> 1.3.9
Date: Wed, 06 Aug 2025 15:42:32 +0000
Message-ID: <431483.c3160680108@nixpkgs.nixlore.dev>
In-Reply-To: <431483@nixpkgs.nixlore.dev>
References: <431483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431483#issuecomment-3160680108
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431483`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16781580500

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431483-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/clrrymanj1jbvbzrsj1xn3h1459dgn95-cursor-1.3.9 \
  /nix/store/qkfhw3in0biggjj51yrrm638r2b6dgky-cursor-1.3.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431483-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/2xnpax54jyisf1qmqzzpn6bmql6r43fz-cursor-1.3.9 \
  /nix/store/yi5iz5f1iyl9yjlxq6k69s8lmbq6pxyv-cursor-1.3.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431483-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/sn3krkpz798rnfzqi9n0dnj432ff0yr6-cursor-1.3.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431483-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/i9n3wmwf1insmsg2ivhwpp1wd6mc9c8c-cursor-1.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs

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
