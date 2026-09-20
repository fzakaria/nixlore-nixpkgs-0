From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-du: modernize
Date: Sun, 20 Sep 2026 18:50:27 +0000
Message-ID: <560759.c5751877600@nixpkgs.nixlore.dev>
In-Reply-To: <560759@nixpkgs.nixlore.dev>
References: <560759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560759#issuecomment-5751877600
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560759`
Commit: [`283d2a3b8f9594835a58f898c17db6566e9ac013`](https://github.com/NixOS/nixpkgs/commit/283d2a3b8f9594835a58f898c17db6566e9ac013) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/283d2a3b8f9594835a58f898c17db6566e9ac013..pull/560759/head))
Merge: [`f4d13d1f30aa1fcaef490fad34bceffdca8accdd`](https://github.com/NixOS/nixpkgs/commit/f4d13d1f30aa1fcaef490fad34bceffdca8accdd)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/35529876201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fq86hji623ja1054l6lcrm2yjgbkcq8w-flake-du-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lyysi0jziwq65q4iw8x9rjralxb6yaki-flake-du-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ypnzbl9704qxh4ci5qiscyqfmhavldrb-flake-du-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flake-du

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flake-du

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flake-du
