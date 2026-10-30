From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.vice-x128: 0-unstable-2026-09-22 -> 0-unstable-2026-10-03
Date: Fri, 30 Oct 2026 11:05:08 +0000
Message-ID: <569879.c6521139847@nixpkgs.nixlore.dev>
In-Reply-To: <569879@nixpkgs.nixlore.dev>
References: <569879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569879#issuecomment-6521139847
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 569879`
Commit: [`e942341506fb061b3fb3c09e151be4ac6b575fa0`](https://github.com/NixOS/nixpkgs/commit/e942341506fb061b3fb3c09e151be4ac6b575fa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e942341506fb061b3fb3c09e151be4ac6b575fa0..pull/569879/head))
Merge: [`abbd8d5c23c284a61e3a48ddc7570355ad077ae0`](https://github.com/NixOS/nixpkgs/commit/abbd8d5c23c284a61e3a48ddc7570355ad077ae0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41038482694/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c81v9ii5klycp72n51qrrqcciqr9gm7b-libretro-vice-xplus4-0-unstable-2026-10-03 \
  /nix/store/1a9hyxf7wdm9g4svd0gq3lwip45fcfdw-libretro-vice-xvic-0-unstable-2026-10-03 \
  /nix/store/c17iyd531hrrar3wwd5m21mfj8mv48zx-libretro-vice-x64dtv-0-unstable-2026-10-03 \
  /nix/store/s6wgvccrz8is0ai19nbwg7k8sddiwzvs-libretro-vice-xcbm2-0-unstable-2026-10-03 \
  /nix/store/1lwd54zaw24xwy1dzk2r7nxsy9wyvvcw-libretro-vice-x64-0-unstable-2026-10-03 \
  /nix/store/hib19fj55xxnbwpa1x4kq65sflwrvh34-libretro-vice-xcbm5x0-0-unstable-2026-10-03 \
  /nix/store/951lc16wv067x9667y763vwxxxwjm4j8-libretro-vice-x64sc-0-unstable-2026-10-03 \
  /nix/store/xhpphiqm8ysv1y061jaacr5xvy7hb3r5-retroarch-with-cores-1.22.2 \
  /nix/store/13wj90snj8p1bi78za5xacgpldiyn9kj-libretro-vice-xpet-0-unstable-2026-10-03 \
  /nix/store/qp1r012fk139zmqln5kzxd0hdbqizbfl-retroarch-with-cores-1.22.2 \
  /nix/store/g76j95llfgxf9rhm9sb4jzygqkzx20lg-libretro-vice-xscpu64-0-unstable-2026-10-03 \
  /nix/store/zji5n29khsiza4zj4laylzwlbyy59fj0-libretro-vice-x128-0-unstable-2026-10-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9fr6kc767sy7f4hmjvkdwqklv15cdhdz-libretro-vice-x64-0-unstable-2026-10-03 \
  /nix/store/hk7qsymzwz2z0q6zpnr3nwkx106rg61w-retroarch-with-cores-1.22.2 \
  /nix/store/cg09yvqky5kyv285z8kj6wnyg74d1fbv-libretro-vice-x128-0-unstable-2026-10-03 \
  /nix/store/fdqz1asfb9kwid4g3m321hxxck3xahii-libretro-vice-x64dtv-0-unstable-2026-10-03 \
  /nix/store/q1dh6isi3wf5mhnmx6284gng6lxffz3m-libretro-vice-xcbm2-0-unstable-2026-10-03 \
  /nix/store/wi0zw92s5zda6dh0na6gz4nbg98raslz-libretro-vice-xcbm5x0-0-unstable-2026-10-03 \
  /nix/store/6d2k6mj33mnyr1glgb69gd4hl33d0sy7-libretro-vice-xpet-0-unstable-2026-10-03 \
  /nix/store/abshwkv5a9chdzrd4rxp8h6rmbb2xqc6-libretro-vice-x64sc-0-unstable-2026-10-03 \
  /nix/store/5l7c4yv4n9h1hhcj0ks9drb5gwfn3am6-retroarch-with-cores-1.22.2 \
  /nix/store/a3kgd3j19zdglj2mjhzw16v0jmb7w234-libretro-vice-xplus4-0-unstable-2026-10-03 \
  /nix/store/igc7fch28apla8qp5023wpbwc90l06ka-libretro-vice-xvic-0-unstable-2026-10-03 \
  /nix/store/5wfrcl90r1rvm0v5vm5aiycghlbkx514-libretro-vice-xscpu64-0-unstable-2026-10-03
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.vice-x64
- libretro.vice-x128
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- libretro.vice-x128
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.vice-x64
- libretro.vice-x64dtv
- retroarch-free
- retroarch-full
