From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.10.1 -> 0.10.2
Date: Mon, 19 Oct 2026 09:49:46 +0000
Message-ID: <575842.c6264425432@nixpkgs.nixlore.dev>
In-Reply-To: <575842@nixpkgs.nixlore.dev>
References: <575842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575842#issuecomment-6264425432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575842`
Commit: [`9d81387ae3e851ba061fda2fb996025bf2e9baad`](https://github.com/NixOS/nixpkgs/commit/9d81387ae3e851ba061fda2fb996025bf2e9baad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d81387ae3e851ba061fda2fb996025bf2e9baad..pull/575842/head))
Merge: [`fb23397d45de2cbea2bd792d0d38df2ea2f245a0`](https://github.com/NixOS/nixpkgs/commit/fb23397d45de2cbea2bd792d0d38df2ea2f245a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39231297937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hs5dpy5v1wnf589fbciwsdr28xf0wgxm-gurk-rs-0.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ljwqhrzp9z5p2g22s0l1b0p64hrv7bw-gurk-rs-0.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2kznlbcvnkv0da70k6l1c4b9rmdznfyy-gurk-rs-0.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gurk-rs
