From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: 0.19.2 -> 0.20.0
Date: Sun, 25 Oct 2026 11:09:21 +0000
Message-ID: <575943.c6396880479@nixpkgs.nixlore.dev>
In-Reply-To: <575943@nixpkgs.nixlore.dev>
References: <575943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575943#issuecomment-6396880479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 575943`
Commit: [`3c51cbda3509233e5a52b0489868f230ff7b3cd1`](https://github.com/NixOS/nixpkgs/commit/3c51cbda3509233e5a52b0489868f230ff7b3cd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c51cbda3509233e5a52b0489868f230ff7b3cd1..pull/575943/head))
Merge: [`d8ac00c395e16e1ccdb12a938deaaa407354e731`](https://github.com/NixOS/nixpkgs/commit/d8ac00c395e16e1ccdb12a938deaaa407354e731)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40186721435/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgmrjk663jqra5dfqiwjr3xagwqzss50-multi-scrobbler-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbp2s51iqfcb5mxq37lk5k6x0l61v08b-multi-scrobbler-0.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zb8jc4i9pzaflbbw7135bawxhzddpgqx-multi-scrobbler-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- multi-scrobbler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- multi-scrobbler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- multi-scrobbler
