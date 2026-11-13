From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: 5.2.5 -> 5.3.0
Date: Fri, 13 Nov 2026 08:03:27 +0000
Message-ID: <587385.c6847522456@nixpkgs.nixlore.dev>
In-Reply-To: <587385@nixpkgs.nixlore.dev>
References: <587385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587385#issuecomment-6847522456
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587385`
Commit: [`a3b3be6ee94ca8f9838f09bc5b287f1b45dc9d01`](https://github.com/NixOS/nixpkgs/commit/a3b3be6ee94ca8f9838f09bc5b287f1b45dc9d01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3b3be6ee94ca8f9838f09bc5b287f1b45dc9d01..pull/587385/head))
Merge: [`ae5d0fc0282824e957a6b77d4792db70687e62cf`](https://github.com/NixOS/nixpkgs/commit/ae5d0fc0282824e957a6b77d4792db70687e62cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43387968010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5dl6m65mm5sz09pkhqp2hmm1bfck1lx-rssguard-5.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfmcypx3d63nvbgzhjw40j3v25526mdd-rssguard-5.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rssguard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rssguard

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rssguard
