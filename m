From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-dune: 0-unstable-2026-05-21 -> 0.1.1-unstable-2026-11-11
Date: Tue, 03 Nov 2026 10:41:01 +0000
Message-ID: <581247.c6601456604@nixpkgs.nixlore.dev>
In-Reply-To: <581247@nixpkgs.nixlore.dev>
References: <581247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581247#issuecomment-6601456604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581247`
Commit: [`c9df1049ca691b824b25d722e666fcb2144e1f63`](https://github.com/NixOS/nixpkgs/commit/c9df1049ca691b824b25d722e666fcb2144e1f63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9df1049ca691b824b25d722e666fcb2144e1f63..pull/581247/head))
Merge: [`2facf009c17026dc6dc442199c80791d195c753e`](https://github.com/NixOS/nixpkgs/commit/2facf009c17026dc6dc442199c80791d195c753e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41618483970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/542b9yfflpr8hv4glig3q77xcdsahyfm-python3.14-tree-sitter-dune-0.1.0+unstable20261030 \
  /nix/store/nzrcs0c7pm1fam806dghmbhjxddnf3ql-python3.13-tree-sitter-dune-0.1.0+unstable20261030 \
  /nix/store/m0hyk8sgci5l7lhd524dhlz232cif2b3-diffsitter-0.8.4 \
  /nix/store/fil43lvflq2xqfhcv255im56pshmjmf2-python3.14-tree-sitter-dune-0.1.0+unstable20261030-dist \
  /nix/store/0c40q4an8j8vd9mbri73vrfkdd04sz0f-tree-sitter-dune-0.1.0-unstable-2026-10-30 \
  /nix/store/ajmi43w36fkl45c9gc24148rzxzxk5as-python3.13-tree-sitter-dune-0.1.0+unstable20261030-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4lyymi5ck2bz94inn3laj7fxi42isl2-python3.13-tree-sitter-dune-0.1.0+unstable20261030-dist \
  /nix/store/f3pl0dxyq1wn04c4whnp133gfd0575hb-python3.14-tree-sitter-dune-0.1.0+unstable20261030-dist \
  /nix/store/mvck0n3hns4x681sk0x1pp9x19n7ary7-tree-sitter-dune-0.1.0-unstable-2026-10-30 \
  /nix/store/cj3rg3qnvrdwh6lrzbw852fjm38pd4cb-python3.14-tree-sitter-dune-0.1.0+unstable20261030 \
  /nix/store/hzs7fs1l6mb2wb8kwpvmckly896wd170-python3.13-tree-sitter-dune-0.1.0+unstable20261030 \
  /nix/store/g76h0hqj35dbjhsc4wb1qyywq9kn7x7r-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqsan6pimmn7psflf61ynx73hw5g0mh7-python3.14-tree-sitter-dune-0.1.0+unstable20261030 \
  /nix/store/5icqiqap1qqj4mpnbswsn59wlmzr1fmp-diffsitter-0.8.4 \
  /nix/store/0c8ix7r90vdd39x3akl55wr7fiz48v0g-tree-sitter-dune-0.1.0-unstable-2026-10-30 \
  /nix/store/q3if33mqpmwzfmbakhvimhysm17kmj8x-python3.13-tree-sitter-dune-0.1.0+unstable20261030 \
  /nix/store/224sy7i149ir9zjyi0jf6zc1mhfwrv6g-python3.14-tree-sitter-dune-0.1.0+unstable20261030-dist \
  /nix/store/07iiv4w1xxa2yg7pl7j3h6g4swzcniws-python3.13-tree-sitter-dune-0.1.0+unstable20261030-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-dune
- python314Packages.tree-sitter-grammars.tree-sitter-dune
- python313Packages.tree-sitter-grammars.tree-sitter-dune

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-dune
- python313Packages.tree-sitter-grammars.tree-sitter-dune
- python314Packages.tree-sitter-grammars.tree-sitter-dune

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-dune
- python314Packages.tree-sitter-grammars.tree-sitter-dune
- tree-sitter-grammars.tree-sitter-dune
