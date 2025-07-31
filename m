From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 14.5.2 -> 14.5.3
Date: Thu, 31 Jul 2025 14:59:23 +0000
Message-ID: <429865.c3140310780@nixpkgs.nixlore.dev>
In-Reply-To: <429865@nixpkgs.nixlore.dev>
References: <429865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429865#issuecomment-3140310780
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429865`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16652360606

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429865-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/s3jzm0m2r35h8v9n5fzsdg93pqf79r8y-cypress-14.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429865-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/xfaznkv1jkazk7fd3rycphiwz14fzvc4-cypress-14.5.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429865-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/ymkx1axj6y0hfc5611xpl9gnmwvjs564-cypress-14.5.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429865-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/dil4kildlhzmjbq5dr3cajs6rbi9wicd-cypress-14.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cypress
