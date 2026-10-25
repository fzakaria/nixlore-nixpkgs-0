From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batik: 1.19 -> 1.20
Date: Sun, 25 Oct 2026 01:50:22 +0000
Message-ID: <576617.c6392138432@nixpkgs.nixlore.dev>
In-Reply-To: <576617@nixpkgs.nixlore.dev>
References: <576617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576617#issuecomment-6392138432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576617`
Commit: [`544264bbe950e7757b508b5214a68a1f257dce5c`](https://github.com/NixOS/nixpkgs/commit/544264bbe950e7757b508b5214a68a1f257dce5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/544264bbe950e7757b508b5214a68a1f257dce5c..pull/576617/head))
Merge: [`3ff3cf4b5ad6aa9c929a343c41efe53e5ccf43ee`](https://github.com/NixOS/nixpkgs/commit/3ff3cf4b5ad6aa9c929a343c41efe53e5ccf43ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40150182828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhbsrqymm8wrdqgvz8p7326idzdhkyi6-batik-1.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9iigwhnbwh8y28big24xj794y24b0xxk-batik-1.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pczl196470199j34lsrm9m1s521cmdc-batik-1.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- batik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- batik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- batik
