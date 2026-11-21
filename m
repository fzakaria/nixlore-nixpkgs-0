From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.10.11 -> 0.10.12
Date: Sat, 21 Nov 2026 22:12:39 +0000
Message-ID: <591397.c7070018008@nixpkgs.nixlore.dev>
In-Reply-To: <591397@nixpkgs.nixlore.dev>
References: <591397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591397#issuecomment-7070018008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591397`
Commit: [`a11aaa4b176466b8c47bf8d1187f66d82ac7a953`](https://github.com/NixOS/nixpkgs/commit/a11aaa4b176466b8c47bf8d1187f66d82ac7a953) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a11aaa4b176466b8c47bf8d1187f66d82ac7a953..pull/591397/head))
Merge: [`6e07d4774acfd85c0d2d5e0c92c0b94cedf93e88`](https://github.com/NixOS/nixpkgs/commit/6e07d4774acfd85c0d2d5e0c92c0b94cedf93e88)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954114955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrs9hnagqn2my4037f26p1vqz7hg0lkb-clash-rs-0.10.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg831r5wjg2n1cfj0ynsxzg7aamyxxyq-clash-rs-0.10.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/540fihf97fkma91cbd0hx0l7vl86nvig-clash-rs-0.10.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clash-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clash-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clash-rs
