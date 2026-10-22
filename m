From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2tv-lite: 2.8.0 -> 2.9.0
Date: Thu, 22 Oct 2026 17:33:22 +0000
Message-ID: <563410.c6347105903@nixpkgs.nixlore.dev>
In-Reply-To: <563410@nixpkgs.nixlore.dev>
References: <563410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563410#issuecomment-6347105903
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563410`
Commit: [`8959005282b5a2a8e31a1039b44d6e577dded46b`](https://github.com/NixOS/nixpkgs/commit/8959005282b5a2a8e31a1039b44d6e577dded46b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8959005282b5a2a8e31a1039b44d6e577dded46b..pull/563410/head))
Merge: [`417a8fde6f9e95f310aaae5588f830078f680be1`](https://github.com/NixOS/nixpkgs/commit/417a8fde6f9e95f310aaae5588f830078f680be1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39817748351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wappx5cw2hfznywpl5vx04lz4i4ssqcc-go2tv-lite-2.7.0 \
  /nix/store/4rxfg8k3mxb5r4sg6w3lv9n2l3cfg71d-go2tv-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/waxm18f8sfwkxnvj4f976214qcyx48j2-go2tv-2.7.0 \
  /nix/store/arpwj5y3hjqxkkn1khsm32fpgvr4adnk-go2tv-lite-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go2tv-lite
- go2tv

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- go2tv-lite
- go2tv

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
