From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emsutil: 0.8.3-unstable-2026-08-03 -> 1.1.6-unstable-2026-11-18
Date: Sun, 22 Nov 2026 00:02:43 +0000
Message-ID: <590213.c7071274072@nixpkgs.nixlore.dev>
In-Reply-To: <590213@nixpkgs.nixlore.dev>
References: <590213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590213#issuecomment-7071274072
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590213`
Commit: [`5e683d8954c9cc1e7e555e46be6a9ddf324e8bcf`](https://github.com/NixOS/nixpkgs/commit/5e683d8954c9cc1e7e555e46be6a9ddf324e8bcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e683d8954c9cc1e7e555e46be6a9ddf324e8bcf..pull/590213/head))
Merge: [`3dd95271e2cfec76c72d4c5872cced68b48433c2`](https://github.com/NixOS/nixpkgs/commit/3dd95271e2cfec76c72d4c5872cced68b48433c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44963812079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yz9dfzjga12zdjawirpq5khdx4np6mq0-python3.13-emsutil-1.1.6-unstable-2026-11-10 \
  /nix/store/2q6xczl111hw6b8hrqsh889cryx9nr62-python3.14-emsutil-1.1.6-unstable-2026-11-10-dist \
  /nix/store/dyhvpi3n6qb0m2iasbr91i7h8gw8xdk2-python3.13-emsutil-1.1.6-unstable-2026-11-10-dist \
  /nix/store/4igsn31nskxy0iqs0419xwcdb8wrg0dz-python3.14-emsutil-1.1.6-unstable-2026-11-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a23wayyihbjlkjr71yf9wj0jqvrvnh51-python3.14-emsutil-1.1.6-unstable-2026-11-10 \
  /nix/store/0ia5asi1zzwzi9hdrri08cpy6pvpy4i6-python3.14-emsutil-1.1.6-unstable-2026-11-10-dist \
  /nix/store/hmhpsj79q9j6k1rmwwrsq76ibjlrk6pa-python3.13-emsutil-1.1.6-unstable-2026-11-10-dist \
  /nix/store/7jzwar9mgp8lnsyy41r5p081chf2w2fm-python3.13-emsutil-1.1.6-unstable-2026-11-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xy4qn4gmm8rffl57lnkvvgkkx14lsk9m-python3.14-emsutil-1.1.6-unstable-2026-11-10-dist \
  /nix/store/80fl8jfgg37p5fzkq513319gfv080v6g-python3.14-emsutil-1.1.6-unstable-2026-11-10 \
  /nix/store/g46h18bfan60ydingm5z6cpygv45y2nk-python3.13-emsutil-1.1.6-unstable-2026-11-10-dist \
  /nix/store/8dhlk52gws3wrc7ag8hj4fay64qqmx4v-python3.13-emsutil-1.1.6-unstable-2026-11-10
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.emerge
- python313Packages.emerge

  :white_check_mark: 2 packages built:

- python314Packages.emsutil
- python313Packages.emsutil

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.emerge
- python314Packages.emerge

  :white_check_mark: 2 packages built:

- python313Packages.emsutil
- python314Packages.emsutil

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.emerge
- python314Packages.emerge

  :white_check_mark: 2 packages built:

- python313Packages.emsutil
- python314Packages.emsutil
