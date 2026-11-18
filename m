From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rembg: 2.0.86 -> 2.0.90
Date: Wed, 18 Nov 2026 23:52:42 +0000
Message-ID: <589754.c6995142890@nixpkgs.nixlore.dev>
In-Reply-To: <589754@nixpkgs.nixlore.dev>
References: <589754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589754#issuecomment-6995142890
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589754`
Commit: [`8118c1bc8a41ccc47df97a6295301c4a5430a054`](https://github.com/NixOS/nixpkgs/commit/8118c1bc8a41ccc47df97a6295301c4a5430a054) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8118c1bc8a41ccc47df97a6295301c4a5430a054..pull/589754/head))
Merge: [`d6ecd2d6ec856bdc118f4d0414432a9c9b2b0bad`](https://github.com/NixOS/nixpkgs/commit/d6ecd2d6ec856bdc118f4d0414432a9c9b2b0bad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44395794792/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f6pg4lnmyvhyjpq6gp3kbmcxnnad4k8g-python3.14-rembg-2.0.87 \
  /nix/store/108ysd5vrrcd9vawxnx4jvrwzq6crnl3-python3.13-rembg-2.0.87-dist \
  /nix/store/2qmzjs3l0g997mvk4grsy0s65vaygjj9-python3.14-rembg-2.0.87-dist \
  /nix/store/i9yia2571zfgn8nsdsc20irw19z2qz89-python3.14-rembg-2.0.87 \
  /nix/store/dg5lp7312xrdxrx0cwr97nyqb4n1d6p2-python3.13-rembg-2.0.87 \
  /nix/store/6l5d6fvcvzyrh9gbli9whwmww3yzjrpc-alpaca-9.2.5 \
  /nix/store/l5f9x71q3n4b164kjgfva47bviqy1nfb-python3.14-rembg-2.0.87-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31gi45985d1vhhrnhqp9dj4g912g51rz-python3.14-rembg-2.0.87-dist \
  /nix/store/4wpihiiyv5pxk8k7addzwgy8mnv9wgjl-python3.14-rembg-2.0.87-dist \
  /nix/store/lsm2gb3qsa548c0x1qcnp3jyhj6xrq13-python3.13-rembg-2.0.87-dist \
  /nix/store/bxw1y8d8dy4r0d16yq2dk878c55r4njn-python3.14-rembg-2.0.87 \
  /nix/store/fx9zdk08m6jyq2yhcd5lpkm3zxzhkj39-python3.13-rembg-2.0.87 \
  /nix/store/j79pajk332why1mv75kr3k32j36gs5nm-alpaca-9.2.5 \
  /nix/store/c0jk41fnsl1dp5axv8piv55yc872phvn-python3.14-rembg-2.0.87
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cgrd2blm8379w79ipf1lsahkfff04cj-python3.14-rembg-2.0.87 \
  /nix/store/3zzyd2anfrjq9mm2kglazlfcbisc6dfh-python3.14-rembg-2.0.87 \
  /nix/store/2d0d23p93ic6q4kixv5awvij8vx2mdvg-python3.13-rembg-2.0.87-dist \
  /nix/store/kmv43bisc9wws2zd2jgwzakcw3a8963b-python3.14-rembg-2.0.87-dist \
  /nix/store/02cm1xig7n3zakr5n248qqj3iw5y1w1h-python3.14-rembg-2.0.87-dist \
  /nix/store/zkjpi2sixgiy03qmq30q85n0j75lygam-python3.13-rembg-2.0.87
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.rembg
- python314Packages.rembg
- rembg
- alpaca

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.rembg
- python313Packages.rembg
- rembg
- alpaca

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.rembg
- python314Packages.rembg
- rembg
