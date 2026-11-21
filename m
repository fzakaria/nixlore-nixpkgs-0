From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corsix-th: 0.70.2 -> 0.70.3
Date: Sat, 21 Nov 2026 21:41:23 +0000
Message-ID: <591459.c7069650009@nixpkgs.nixlore.dev>
In-Reply-To: <591459@nixpkgs.nixlore.dev>
References: <591459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591459#issuecomment-7069650009
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591459`
Commit: [`e02008b55440de44b7523d966ff8482083684d63`](https://github.com/NixOS/nixpkgs/commit/e02008b55440de44b7523d966ff8482083684d63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e02008b55440de44b7523d966ff8482083684d63..pull/591459/head))
Merge: [`d169e8047a06163c641fcfe815a47c2862e96a3d`](https://github.com/NixOS/nixpkgs/commit/d169e8047a06163c641fcfe815a47c2862e96a3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952444151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wph94c1vdar1pggqbhcmcf9z9zgpz3hl-corsix-th-0.70.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2sv84lq5nb59b8wh98abp5a0fgcq551c-corsix-th-0.70.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xx0ff52zqjg1ly2iz79zblhfvdcxndrk-corsix-th-0.70.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corsix-th

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corsix-th

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- corsix-th
