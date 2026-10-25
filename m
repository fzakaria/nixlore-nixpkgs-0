From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rs-reticulum: 1.2.0 -> 1.3.0
Date: Sun, 25 Oct 2026 01:43:17 +0000
Message-ID: <576554.c6392075848@nixpkgs.nixlore.dev>
In-Reply-To: <576554@nixpkgs.nixlore.dev>
References: <576554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576554#issuecomment-6392075848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576554`
Commit: [`22c4cd6114eda2202fde43834452bcc57cc09a81`](https://github.com/NixOS/nixpkgs/commit/22c4cd6114eda2202fde43834452bcc57cc09a81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22c4cd6114eda2202fde43834452bcc57cc09a81..pull/576554/head))
Merge: [`b4ba743e5162351784ac5251a4338c5e7072bfac`](https://github.com/NixOS/nixpkgs/commit/b4ba743e5162351784ac5251a4338c5e7072bfac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149871988/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibywksn64shm8irzn48y4rb1x3kpzw0k-rs-reticulum-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6drqn2w7kk3j8l3glx33dqx257qlabhz-rs-reticulum-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/522xpqp4y3kjkygjacr3n0r5if56b1n4-rs-reticulum-1.3.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- rs-lxmf

  :white_check_mark: 1 package built:

- rs-reticulum

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rs-lxmf

  :white_check_mark: 1 package built:

- rs-reticulum

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rs-lxmf

  :white_check_mark: 1 package built:

- rs-reticulum
