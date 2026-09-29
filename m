From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexora: init at 0.3.1
Date: Tue, 29 Sep 2026 01:10:23 +0000
Message-ID: <567906.c5881708407@nixpkgs.nixlore.dev>
In-Reply-To: <567906@nixpkgs.nixlore.dev>
References: <567906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567906#issuecomment-5881708407
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 567906`
Commit: [`ff9ad2338e219a44db42f77a10c9c2ff7f41b685`](https://github.com/NixOS/nixpkgs/commit/ff9ad2338e219a44db42f77a10c9c2ff7f41b685) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff9ad2338e219a44db42f77a10c9c2ff7f41b685..pull/567906/head))
Merge: [`ce7496db3fb54b5e5d4eb9bea4cd386531db8403`](https://github.com/NixOS/nixpkgs/commit/ce7496db3fb54b5e5d4eb9bea4cd386531db8403)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/36506020601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/15drvgilzwzdcrv27jwvm5qg0i30747i-hexora-0.3.1-dist \
  /nix/store/zx4a7my0i8pdwah7pl263x7qca5w61hq-hexora-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/mvi3r6yi524swwzyymfyy4rwm8ipnz4h-hexora-0.3.1 \
  /nix/store/z3wky04zvrhrn4ncax56agzcx4x77l30-hexora-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/d7k0y7dj2g67fl92hvb90rv142lnray8-hexora-0.3.1-dist \
  /nix/store/skaag9i8a1mh8l38fb0vmg2k4icmd6dh-hexora-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hexora

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hexora

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hexora
