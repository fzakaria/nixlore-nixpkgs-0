From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juicefs: 1.4.1 -> 1.4.2
Date: Sun, 25 Oct 2026 10:41:33 +0000
Message-ID: <577405.c6396626975@nixpkgs.nixlore.dev>
In-Reply-To: <577405@nixpkgs.nixlore.dev>
References: <577405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577405#issuecomment-6396626975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577405`
Commit: [`455a49c4a8d60f2341805d1b5456cec254513593`](https://github.com/NixOS/nixpkgs/commit/455a49c4a8d60f2341805d1b5456cec254513593) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/455a49c4a8d60f2341805d1b5456cec254513593..pull/577405/head))
Merge: [`7e57c0c0e4f2e20fa3aa67868c0764d997217644`](https://github.com/NixOS/nixpkgs/commit/7e57c0c0e4f2e20fa3aa67868c0764d997217644)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40185130965/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbd46crj6jngkzg345zkr2d77qmvdfbs-juicefs-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1ynljx6s0jl7fxgdvspjxbg12a2h369-juicefs-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90x1gn5fdl4n3zcmnbw1zplw0qj3qh7d-juicefs-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- juicefs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- juicefs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- juicefs
