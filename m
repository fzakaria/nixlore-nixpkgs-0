From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-codspeed: 5.0.2 -> 5.0.3
Date: Tue, 20 Oct 2026 09:37:27 +0000
Message-ID: <573959.c6288007552@nixpkgs.nixlore.dev>
In-Reply-To: <573959@nixpkgs.nixlore.dev>
References: <573959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573959#issuecomment-6288007552
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573959`
Commit: [`6ea9eccd2ca90e0329167f7b821cfcd7b7a7f220`](https://github.com/NixOS/nixpkgs/commit/6ea9eccd2ca90e0329167f7b821cfcd7b7a7f220) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ea9eccd2ca90e0329167f7b821cfcd7b7a7f220..pull/573959/head))
Merge: [`2d6407d8e45e22ff0dda34466762f0ef0b8dfb4f`](https://github.com/NixOS/nixpkgs/commit/2d6407d8e45e22ff0dda34466762f0ef0b8dfb4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39397714741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9xv6j53pqisr8wbnqgwriq2flphpcs4-cargo-codspeed-5.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iq6xizfbikmrbmg8v4h2f3w98i117lm7-cargo-codspeed-5.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2kkvzbhh2s6vj06n5r332hws5qqf1p1j-cargo-codspeed-5.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-codspeed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-codspeed

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-codspeed
