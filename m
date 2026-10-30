From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.datatypes: 1.5.0 -> 1.6.0
Date: Fri, 30 Oct 2026 07:49:04 +0000
Message-ID: <580000.c6517677871@nixpkgs.nixlore.dev>
In-Reply-To: <580000@nixpkgs.nixlore.dev>
References: <580000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580000#issuecomment-6517677871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580000`
Commit: [`6a3b2621212391a72ea19e73d08234db75bda32b`](https://github.com/NixOS/nixpkgs/commit/6a3b2621212391a72ea19e73d08234db75bda32b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a3b2621212391a72ea19e73d08234db75bda32b..pull/580000/head))
Merge: [`00ac4cc086847e181048592f4481d4b09f46e0ef`](https://github.com/NixOS/nixpkgs/commit/00ac4cc086847e181048592f4481d4b09f46e0ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41021017700/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r2xkhqalbhk63rxsr0cjqzrry0b0p5cx-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/b6a8w10rvdkyba9qvkpls8lfrbzvd2xi-octave-11.3.0-statistics-1.8.4 \
  /nix/store/8kr66nn0bx9slcw8y825bmla2yv5gy1g-octave-11.3.0-financial-0.5.4 \
  /nix/store/0j2jmc31qjj7s9d445xl39jl708ccmlb-octave-11.3.0-datatypes-1.6.0 \
  /nix/store/1bi76gwgz6zz5ssj32rvn4mhq1icslqa-octave-11.3.0-optim-1.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqv2d4l4hn0fhgl6pm82xwkrw3zw2mff-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/7nlbnbswsj4jh2sw3ad9hn1sl36qhn22-octave-11.3.0-datatypes-1.6.0 \
  /nix/store/wa9gks72gxqfby5yb9z9h6z8xylbsb6j-octave-11.3.0-optim-1.6.3 \
  /nix/store/40kcklbmpba2cr4l425lkbizxz5gcivc-octave-11.3.0-statistics-1.8.4 \
  /nix/store/yii8djkkghcqw90kvhbj2g3wlim3dq52-octave-11.3.0-financial-0.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fppgqw1b7kc1danf5hxk3lw7ls0mg20x-octave-11.3.0-optim-1.6.3 \
  /nix/store/mk7297f4z2c9vsqxqsv8sk5brlvzb554-octave-11.3.0-financial-0.5.4 \
  /nix/store/p28yffqw0j9kdziq9ayyimm2n4afqnlh-octave-11.3.0-statistics-1.8.4 \
  /nix/store/1bqs1ffi70n6mpi69gsn9116r4ij1bbq-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/xlwafzhdfw7n6b7rx6njisaynfd18jh8-octave-11.3.0-datatypes-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.statistics
- octavePackages.optim
- octavePackages.ncarray

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- octavePackages.datatypes
- octavePackages.ncarray
- octavePackages.statistics
- octavePackages.optim
- octavePackages.financial

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.ncarray
- octavePackages.optim
- octavePackages.statistics
