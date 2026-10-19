From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrserver: 145.2 -> 147
Date: Mon, 19 Oct 2026 10:52:11 +0000
Message-ID: <575777.c6265517501@nixpkgs.nixlore.dev>
In-Reply-To: <575777@nixpkgs.nixlore.dev>
References: <575777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575777#issuecomment-6265517501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575777`
Commit: [`7c7baec84311af925f8b8b01dd783150ef79ef07`](https://github.com/NixOS/nixpkgs/commit/7c7baec84311af925f8b8b01dd783150ef79ef07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c7baec84311af925f8b8b01dd783150ef79ef07..pull/575777/head))
Merge: [`4106c8c33793c20e550b21ba8aee204e67c4ec3c`](https://github.com/NixOS/nixpkgs/commit/4106c8c33793c20e550b21ba8aee204e67c4ec3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39239468618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3q81cm4vphvmqdzfvhwwq3qp57ixfrk9-torrserver-147
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dh460hvm5kk2g4rsczgy8bhn5a924ycr-torrserver-147
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvqmr2icrk3zf34v5pz4lykljvq5rkla-torrserver-147
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- torrserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- torrserver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- torrserver
