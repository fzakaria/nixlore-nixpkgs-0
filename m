From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.8.1 -> 6.8.2
Date: Sat, 19 Jul 2025 05:01:17 +0000
Message-ID: <426399.c3091740072@nixpkgs.nixlore.dev>
In-Reply-To: <426399@nixpkgs.nixlore.dev>
References: <426399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426399#issuecomment-3091740072
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426399`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16385174807

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426399-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/3i9winx0vgyf0q2qf9i7harkig1r8j1k-wordpress-6.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426399-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/8xn3x1i4rx7wy48gg6sagan05zj3m95f-wordpress-6.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426399-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/0hx454qsmfcla49hif25k7sjfq1p913r-wordpress-6.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426399-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/cr7h9gjkrvmdkc473jk9ca6q0gajc7bq-wordpress-6.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wordpress (wordpress_6_8)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wordpress (wordpress_6_8)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wordpress (wordpress_6_8)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wordpress (wordpress_6_8)
