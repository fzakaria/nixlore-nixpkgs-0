From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit-logo: 0.3.0 -> 0.4.0
Date: Fri, 14 Aug 2026 21:22:42 +0000
Message-ID: <552792.c5298303472@nixpkgs.nixlore.dev>
In-Reply-To: <552792@nixpkgs.nixlore.dev>
References: <552792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552792#issuecomment-5298303472
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 552792`
Commit: [`6324df0cfcd698020ff5f9edc18147c0b0b6a54e`](https://github.com/NixOS/nixpkgs/commit/6324df0cfcd698020ff5f9edc18147c0b0b6a54e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6324df0cfcd698020ff5f9edc18147c0b0b6a54e..pull/552792/head))
Merge: [`ccb936f7e9bc949474d96e888d29484110634bb7`](https://github.com/NixOS/nixpkgs/commit/ccb936f7e9bc949474d96e888d29484110634bb7)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31841780515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dnskvhsxy44gh8yykijbjcpl54b5wvv2-bit-logo-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36kyfd1rp7vqbga39xyfwgbq569m9khq-bit-logo-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cx4k59vk0qf9bms4fccwg65g16a03byz-bit-logo-0.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- bit-logo
