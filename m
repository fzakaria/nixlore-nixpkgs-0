From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oras: 1.3.4 -> 1.3.5
Date: Mon, 19 Oct 2026 10:11:18 +0000
Message-ID: <575825.c6264809429@nixpkgs.nixlore.dev>
In-Reply-To: <575825@nixpkgs.nixlore.dev>
References: <575825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575825#issuecomment-6264809429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575825`
Commit: [`5d1d902c91a8716fb5f0a41e8f2b6458decf3c94`](https://github.com/NixOS/nixpkgs/commit/5d1d902c91a8716fb5f0a41e8f2b6458decf3c94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d1d902c91a8716fb5f0a41e8f2b6458decf3c94..pull/575825/head))
Merge: [`71439efce9f7f58fea297555c0880e520277f2e2`](https://github.com/NixOS/nixpkgs/commit/71439efce9f7f58fea297555c0880e520277f2e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39233951184/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9w09kxdidbrxli2x9kggn2jd8971j2w-copacetic-0.14.2 \
  /nix/store/chp02wm2gdw4s0kp6qwsrx6qqv131bs3-oras-1.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zadx3fcy4h8b3hz13dym1khf5brmdfyq-oras-1.3.5 \
  /nix/store/48fsn5q0fm043sfqrlhwgwjfwy1wzcdk-copacetic-0.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwlmc1lbf9f9zavc27pnsfxb83m31sys-oras-1.3.5 \
  /nix/store/yv94bac15xci823jsvi1lk9l53a834jn-copacetic-0.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oras
- copacetic

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oras
- copacetic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- copacetic
- oras
