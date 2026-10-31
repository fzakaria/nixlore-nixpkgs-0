From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspellDicts.en: 2020.12.07-0 -> 2026.02.25-0
Date: Sat, 31 Oct 2026 11:55:44 +0000
Message-ID: <496165.c6543041235@nixpkgs.nixlore.dev>
In-Reply-To: <496165@nixpkgs.nixlore.dev>
References: <496165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496165#issuecomment-6543041235
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 496165 --eval local`
Commit: [`1bbe255dbe3699db41ce3ac62477a0907dc3e74b`](https://github.com/NixOS/nixpkgs/commit/1bbe255dbe3699db41ce3ac62477a0907dc3e74b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bbe255dbe3699db41ce3ac62477a0907dc3e74b..pull/496165/head))
Merge: [`740154e6a62bb1dbe99957172a28b846e44a622a`](https://github.com/NixOS/nixpkgs/commit/740154e6a62bb1dbe99957172a28b846e44a622a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41194630212/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9v7kap2zmyxi9yd64ymb4w1q0xwda6j-perl5.42.3-Text-Aspell-0.09-devdoc \
  /nix/store/24gbpimm021vfiqzxm95yyvdjwmjrs0p-retext-8.1.0 \
  /nix/store/j00z1bbma29ilfazinasl2nn21npk2a5-python3.13-aspell-python-py3-1.15 \
  /nix/store/7k8cd241n4kc8mqksacfhj5slmwlfns7-python3.14-aspell-python-py3-1.15-dist \
  /nix/store/jqzibj6q18qjaq8s4lwp4kz8xp0znwdr-ding-1.9 \
  /nix/store/qln6qbb8ziymlmq6r5d70q6nv1x79g8w-python3.13-aspell-python-py3-1.15-dist \
  /nix/store/mka137qlq7fw428661rl76vwkg8zzwsr-aspell-dict-en-2026.02.25-0 \
  /nix/store/jpvyq04iv2im26g58yqmyn10b8c4fcx3-python3.14-aspell-python-py3-1.15 \
  /nix/store/pyj3511ll5fwsaag10x62qxy7aziqfpa-retext-8.1.0-dist \
  /nix/store/phwyhagghbpc2x4abmbppavwrnh302q2-perl5.42.3-Text-Aspell-0.09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rlhifjj4mvzczjr9czrihdlwfssrkhvc-aspell-dict-en-2026.02.25-0 \
  /nix/store/vm6z0w6jjz8a6hwl26r13ndgb1skfy4m-ding-1.9 \
  /nix/store/nr2a0p13p8ma38dfzah9zf4fp1z6q3dm-retext-8.1.0-dist \
  /nix/store/9s8b3wih9ir0z8vay8f7vxxxnfm6w4qy-perl5.42.3-Text-Aspell-0.09 \
  /nix/store/fq73v5pcahgb4434r28nnqjc6birbkq6-python3.14-aspell-python-py3-1.15-dist \
  /nix/store/vxf96n178bwdj0jh12yg9l977jvqwsx4-python3.13-aspell-python-py3-1.15-dist \
  /nix/store/lc73f7c0rcy4lbbqzvw6xn9shkmr51sr-perl5.42.3-Text-Aspell-0.09-devdoc \
  /nix/store/xn5dhhl12cqjhrvd88g0kc5a5s0i1iwk-python3.14-aspell-python-py3-1.15 \
  /nix/store/a5yy5s51yqjspfvv9dwxdi1l4cn7h68k-python3.13-aspell-python-py3-1.15 \
  /nix/store/gl7vwipd2sgaq3kwc2czswr5qf4apxff-retext-8.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gcbyha84j13q6i91cjwva55di71dc2m-python3.13-aspell-python-py3-1.15 \
  /nix/store/2r97ykyigxqbnyvh14gkws4cvsidhy86-python3.13-aspell-python-py3-1.15-dist \
  /nix/store/9fx4fgm76yw05gymlma487nz9k8q2pan-python3.14-aspell-python-py3-1.15 \
  /nix/store/c1h9j500qqkgb82rhdg1503b6zv9qjxg-aspell-dict-en-2026.02.25-0 \
  /nix/store/zar02qvc8ndzsjr0ymdgygjnwh78zw46-perl5.42.3-Text-Aspell-0.09-devdoc \
  /nix/store/mn8aswrzldh4hm2xg5sk7cqdkibj32r1-python3.14-aspell-python-py3-1.15-dist \
  /nix/store/vafl07zmgwcw14nicx7b19mgkzl99c9z-perl5.42.3-Text-Aspell-0.09
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- codespell
- troubadix

  :white_check_mark: 6 packages built:

- aspellDicts.en
- perlPackages.TextAspell (perl5Packages.TextAspell)
- python313Packages.aspell-python-py3
- python314Packages.aspell-python-py3
- ding
- retext

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- codespell
- troubadix

  :white_check_mark: 6 packages built:

- aspellDicts.en
- perlPackages.TextAspell (perl5Packages.TextAspell)
- python313Packages.aspell-python-py3
- python314Packages.aspell-python-py3
- ding
- retext

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- codespell
- retext
- troubadix

  :white_check_mark: 4 packages built:

- aspellDicts.en
- perlPackages.TextAspell (perl5Packages.TextAspell)
- python313Packages.aspell-python-py3
- python314Packages.aspell-python-py3
