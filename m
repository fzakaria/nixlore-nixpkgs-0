From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rosbags: 0.11.9 -> 0.11.11
Date: Mon, 30 Nov 2026 23:03:37 +0000
Message-ID: <595625.c7294658902@nixpkgs.nixlore.dev>
In-Reply-To: <595625@nixpkgs.nixlore.dev>
References: <595625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595625#issuecomment-7294658902
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595625`
Commit: [`b5d6ac054beeb65cf8bcde7ff35e22db70ae6635`](https://github.com/NixOS/nixpkgs/commit/b5d6ac054beeb65cf8bcde7ff35e22db70ae6635) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5d6ac054beeb65cf8bcde7ff35e22db70ae6635..pull/595625/head))
Merge: [`287dd2a05bfbb3ab5793572dd81dfa310219d8a7`](https://github.com/NixOS/nixpkgs/commit/287dd2a05bfbb3ab5793572dd81dfa310219d8a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46524862433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6i3w9g1ipkl09fgz5537rx5k53abinh-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/yyqdqsw0qdly607gib4banclf4hg4bm6-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/80j4vjvsgah3n0rvf2mgv867h4xwl2hd-python3.14-ouster-sdk-1.0.1 \
  /nix/store/yscspdjh7mvfj7j737jwbs3kk4rhwzca-python3.14-rosbags-0.11.11-dist \
  /nix/store/00kif4rlsys8wpi2wrinqk5rra9alpm0-python3.13-rosbags-0.11.11-dist \
  /nix/store/ixwx2iq2nz2mbkczdygj4jxhd2q76dxg-python3.14-rosbags-0.11.11 \
  /nix/store/naijj3ih1a8i253i1l7h10bpmbqkgr49-python3.13-rosbags-0.11.11 \
  /nix/store/3bcrvnca6l7sbhibj0hnw388jml31cn1-python3.13-ouster-sdk-1.0.1 \
  /nix/store/1rv3spd3snn5x7s5vldv9ndavs6gsgq4-python3.14-ouster-sdk-1.0.1 \
  /nix/store/xsjgd0sqwp6jw5440a8fr96i1p2qg0fi-python3.13-ouster-sdk-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrscmnvyvsglcxxz5h6y7wc49z4ci5cz-python3.13-ouster-sdk-1.0.1-dist \
  /nix/store/c3c64xj8vjwn0lk39r9fbwfap7vj04v9-python3.13-rosbags-0.11.11-dist \
  /nix/store/kvid35mpswvrdlcw1nz8vx2b5837c47l-python3.14-rosbags-0.11.11-dist \
  /nix/store/nfj9iwyqy86i95qygn0c9hrkly3ih5ki-python3.13-rosbags-0.11.11 \
  /nix/store/wkhd38jgdx4i7p8g7sdazr2ny90k2c60-python3.14-ouster-sdk-1.0.1 \
  /nix/store/i0930vkfz5l8n92zyg6q900xjrv3xnf7-python3.13-ouster-sdk-1.0.1 \
  /nix/store/kjzc8l38naarq5aiycpp0rh5dxv3jwlh-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/fd9azzdf6x5mylxvbycvsfmrz28f8bs2-python3.14-ouster-sdk-1.0.1-dist \
  /nix/store/kis1blhd7kyfx29icl2c33jm1f4lp2n8-python3.14-ouster-sdk-1.0.1 \
  /nix/store/prgaiavx2qql5bz7py1bp5wf41bf6j0q-python3.14-rosbags-0.11.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3hcm8x64csq80bi0rcrbp8jff7s2hyx-python3.14-rosbags-0.11.11 \
  /nix/store/kzjq2rw8mv7dr2hfl1lxk6bzl45p6jl2-python3.13-rosbags-0.11.11-dist \
  /nix/store/4av0y8xqkgjkhgai9vl9mrklkpjca5ls-python3.13-rosbags-0.11.11 \
  /nix/store/i5b6vwj36p2n2r1avpd6wixar29amh9v-python3.14-rosbags-0.11.11-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.rosbags
- ouster-cli
- python314Packages.rosbags
- python314Packages.ouster-sdk
- python313Packages.ouster-sdk

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.rosbags
- python313Packages.ouster-sdk
- python314Packages.rosbags
- python314Packages.ouster-sdk
- ouster-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- ouster-cli
- python313Packages.ouster-sdk
- python314Packages.ouster-sdk

  :white_check_mark: 2 packages built:

- python313Packages.rosbags
- python314Packages.rosbags
