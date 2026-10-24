From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Sat, 24 Oct 2026 22:14:40 +0000
Message-ID: <558201.c6390200464@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#issuecomment-6390200464
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558201`
Commit: [`2b189d6a54ad97c4c7ac68d53472f894acc57985`](https://github.com/NixOS/nixpkgs/commit/2b189d6a54ad97c4c7ac68d53472f894acc57985) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b189d6a54ad97c4c7ac68d53472f894acc57985..pull/558201/head))
Merge: [`f8de203873094da9aa85248ab0c2f890c6893ea7`](https://github.com/NixOS/nixpkgs/commit/f8de203873094da9aa85248ab0c2f890c6893ea7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136806058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dvp0xwrg0vhdxmz59qzgl7xs09andn37-octave-11.3.0-financial-0.5.4 \
  /nix/store/76mm1q5jdwg1wwn6z1k55kz28zn09g1n-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/gnq05wi4yzqinryahaa55g0aiy76clql-octave-11.3.0-statistics-2.0.1 \
  /nix/store/azv0nwybkl902p9sny7g60spi751jwz8-octave-11.3.0-optim-1.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sp3043aswbnfma8f07pkskngkwc1nj2s-octave-11.3.0-statistics-2.0.1 \
  /nix/store/jq74lyvq6h6mf12ny83lz9jk5z9n0abw-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/y26llkj2brz2zwap13qh01if73lgr8d6-octave-11.3.0-financial-0.5.4 \
  /nix/store/yv0frl2fvb622l2yxiv194pjv0m8hsk8-octave-11.3.0-optim-1.6.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2c6wd73xnw27x147ril9pm6nfqdvm6wm-octave-11.3.0-optim-1.6.3 \
  /nix/store/4hwh3yh1k88c00vhy951z1gzizhggzqb-octave-11.3.0-financial-0.5.4 \
  /nix/store/zawqgjwq67diivgh0jphasd5y7lghnq0-octave-11.3.0-statistics-2.0.1 \
  /nix/store/8mzqlvsf88jkpf84jgdshs7w29gkfxq6-octave-11.3.0-ncarray-1.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.statistics
- octavePackages.ncarray
- octavePackages.optim

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.statistics
- octavePackages.ncarray
- octavePackages.optim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.ncarray
- octavePackages.optim
- octavePackages.statistics
