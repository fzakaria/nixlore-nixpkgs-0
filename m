From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.13.2 -> 0.13.3
Date: Fri, 20 Nov 2026 20:29:08 +0000
Message-ID: <590975.c7049882490@nixpkgs.nixlore.dev>
In-Reply-To: <590975@nixpkgs.nixlore.dev>
References: <590975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590975#issuecomment-7049882490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590975`
Commit: [`90bd049e9440709ed23f061d604504b5a592a399`](https://github.com/NixOS/nixpkgs/commit/90bd049e9440709ed23f061d604504b5a592a399) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90bd049e9440709ed23f061d604504b5a592a399..pull/590975/head))
Merge: [`a6bcbb8761896837c461abec71d292540e803b30`](https://github.com/NixOS/nixpkgs/commit/a6bcbb8761896837c461abec71d292540e803b30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810277068/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jzc404llx1g0jdfd8i0xswqqqwsnlxn-kcl-0.13.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7i84ddh01x596z89cqhawz3kc6sin5v-kcl-0.13.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7y6hp0n0yshnf3qp2k4g3r2i7fvcs7m-kcl-0.13.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kcl
