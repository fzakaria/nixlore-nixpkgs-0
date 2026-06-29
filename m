From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] comlsldd: init at 0-unstable-2026-06-27
Date: Mon, 29 Jun 2026 20:29:39 +0000
Message-ID: <536218.c4836745112@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218#issuecomment-4836745112
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536218`
Commit: [`a2be7cfcf1a09f40c1b5e272f922cbcf2ed1f840`](https://github.com/NixOS/nixpkgs/commit/a2be7cfcf1a09f40c1b5e272f922cbcf2ed1f840) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2be7cfcf1a09f40c1b5e272f922cbcf2ed1f840..pull/536218/head))
Merge: [`bdb861668b05fc949fb1ca4516f042860c14ca5e`](https://github.com/NixOS/nixpkgs/commit/bdb861668b05fc949fb1ca4516f042860c14ca5e)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28400148315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/shsr4rsgy5sjzgwpri5jzi0rc5ls1k0j-python3.13-pylsl-1.18.1 \
  /nix/store/rf945wap1ng6b4ssnwkvmshmr0h5skd8-python3.14-pylsl-1.18.1-dist \
  /nix/store/4s348fd7mxz91wwa4zf2srlq24n481wh-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/5da95mkh3dyk6v3chqbrbfs55skciagc-comlsldd-0-unstable-2026-06-29-debug \
  /nix/store/199nbvl447bv26fiv4i00k63a6jcpc7q-liblsl-1.17.5-unstable-TEMPORARY-debug \
  /nix/store/ql8356682q63wynlawnrbgmqk26pg4j4-python3.14-pylsl-1.18.1 \
  /nix/store/18vgjp21vc6k3gvqi27129jrjgyaal0m-python3.13-pylsl-1.18.1-dist \
  /nix/store/1vb7wxlr7k692q4qs8nqsd9d4470l0ly-comlsldd-0-unstable-2026-06-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/vp6sr104kwavi1kfc882wdb365bcwnjy-comlsldd-0-unstable-2026-06-29-debug \
  /nix/store/lzb1p1jsfxnyyrp37ab1qc7c6clsgbjr-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/ypr4fjv5fz32dna542nhlg9vqjv1fc12-python3.14-pylsl-1.18.1 \
  /nix/store/jbqjff4yzkdf073m33687gbg305i4b45-python3.13-pylsl-1.18.1 \
  /nix/store/7jazljv1nnpmy0bm689wc31mhspzv0dy-python3.13-pylsl-1.18.1-dist \
  /nix/store/6r0yrn8jsp4i1nvjynpk2lp0yns89c7r-python3.14-pylsl-1.18.1-dist \
  /nix/store/aapaipx6zyxrljnxhg6w5jvhqix2ma85-comlsldd-0-unstable-2026-06-29 \
  /nix/store/27z48sbidyc57hrsgwv9yipqjcjzvxa3-liblsl-1.17.5-unstable-TEMPORARY-debug
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/4sys8h1k07gcr59wmbl1lrhwbay5mhaq-python3.13-pylsl-1.18.1 \
  /nix/store/k53yspgx09ir61qkc116wkxgsj7pff2m-comlsldd-0-unstable-2026-06-29 \
  /nix/store/vxxhg80j3s3zpakwv3966lih6a613kn5-python3.14-pylsl-1.18.1-dist \
  /nix/store/4airahj708x14gb7g6kbmrm66pq460yg-python3.14-pylsl-1.18.1 \
  /nix/store/rixarj911ky22cx5z41yggp0yi4i1lss-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/cwqk2hpr7g3pw1s9sd296d1zk5xx6w2b-python3.13-pylsl-1.18.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/6qc4jjhzzj2mkfr3rfdjidj4rqdpq96r-python3.14-pylsl-1.18.1-dist \
  /nix/store/ghjq2kgnslrblyr20hh1vsy2z7vzg22q-comlsldd-0-unstable-2026-06-29 \
  /nix/store/cplj3p3slwkbvgc0x6blrd8p1iac3q97-python3.14-pylsl-1.18.1 \
  /nix/store/ykmqkgzjb3ffa7cfnxkzvl52fbiw4810-python3.13-pylsl-1.18.1-dist \
  /nix/store/9s4xx9x124vcipk8r4q146038w7395ix-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/s4kkkd42vgg991727zaw9m3cnimrwksc-python3.13-pylsl-1.18.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl
