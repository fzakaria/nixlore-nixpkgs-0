From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: 2.17.0 -> 3.1.0
Date: Fri, 06 Nov 2026 04:56:26 +0000
Message-ID: <582847.c6677282992@nixpkgs.nixlore.dev>
In-Reply-To: <582847@nixpkgs.nixlore.dev>
References: <582847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582847#issuecomment-6677282992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582847`
Commit: [`45e0b722de7da26466284e57a4e9138aac1d16b1`](https://github.com/NixOS/nixpkgs/commit/45e0b722de7da26466284e57a4e9138aac1d16b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45e0b722de7da26466284e57a4e9138aac1d16b1..pull/582847/head))
Merge: [`6fa18efff213ded930fc047be405da55e02c7cad`](https://github.com/NixOS/nixpkgs/commit/6fa18efff213ded930fc047be405da55e02c7cad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42157410079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/plqa15ns2y89y6h5vndzkcjh9m6li8vv-satisfactorymodmanager-3.1.0 \
  /nix/store/nixc6icylh911fywslmf23cn2bfa6hwh-spotiflac-7.2.2 \
  /nix/store/j9qccnz5904m99phfxpxbqpnyxsx4x1h-wails-3.1.0 \
  /nix/store/q4hi3aikwqgcx7h7482zhv0nqw9ga3jm-tiny-rdm-1.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ncrb2rdmyqmyi49r3x5ckvjf8ly0c9id-spotiflac-7.2.2 \
  /nix/store/j2xrmr6djmfldl374i9fsmin78ca55vx-satisfactorymodmanager-3.1.0 \
  /nix/store/smha0kal57x25va1l0bzi2is32ywmb4w-tiny-rdm-1.2.7 \
  /nix/store/424fdsv96m565qag93q05zsi1sys8mby-wails-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7w0kmr8856rzd7kh9f3b850riqkp3knl-wails-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- spotiflac
- wails
- satisfactorymodmanager
- tiny-rdm

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- satisfactorymodmanager
- wails
- tiny-rdm
- spotiflac

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wails
