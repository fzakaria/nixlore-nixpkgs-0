From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xknx: 3.20.0 -> 4.1.1
Date: Tue, 20 Oct 2026 05:06:19 +0000
Message-ID: <574852.c6283834779@nixpkgs.nixlore.dev>
In-Reply-To: <574852@nixpkgs.nixlore.dev>
References: <574852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574852#issuecomment-6283834779
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574852`
Commit: [`9e7ed91d29e93942a5e94620b399af3682d16463`](https://github.com/NixOS/nixpkgs/commit/9e7ed91d29e93942a5e94620b399af3682d16463) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e7ed91d29e93942a5e94620b399af3682d16463..pull/574852/head))
Merge: [`03dae7ac43c1d11bf6e4a333fcc7653ff979c8ab`](https://github.com/NixOS/nixpkgs/commit/03dae7ac43c1d11bf6e4a333fcc7653ff979c8ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39371425663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwv9ypimcj7rblcdwz291h5ajrxlbcpy-python3.14-xknx-4.0.0 \
  /nix/store/mbc02ysnvr01y84q1pcxycgizpair9y4-python3.13-xknx-4.0.0-dist \
  /nix/store/m1dj1bbsnv0alxlhgbigwp1yv7ra8h1m-python3.13-xknx-4.0.0 \
  /nix/store/9f8s682a9nqq2jphhjdkp7kjpq3kd5wf-python3.14-xknx-4.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvz84z03w6wnfvis5gj24azmy94dq6cv-python3.13-xknx-4.0.0-dist \
  /nix/store/f3rpcc8lr9xwa0a44mjwzh95d2r2cals-python3.13-xknx-4.0.0 \
  /nix/store/dpm3m81za6qnm9gn3fxxnwpawplrjpls-python3.14-xknx-4.0.0 \
  /nix/store/gb1wygjgy5636wdx0gxd9kywdmg529w5-python3.14-xknx-4.0.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.knx

  :white_check_mark: 2 packages built:

- python314Packages.xknx
- python313Packages.xknx

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.knx

  :white_check_mark: 2 packages built:

- python314Packages.xknx
- python313Packages.xknx

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
