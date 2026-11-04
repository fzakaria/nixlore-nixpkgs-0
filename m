From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: 1.25.0 -> 1.46.0
Date: Wed, 04 Nov 2026 20:31:02 +0000
Message-ID: <554916.c6641375135@nixpkgs.nixlore.dev>
In-Reply-To: <554916@nixpkgs.nixlore.dev>
References: <554916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554916#issuecomment-6641375135
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 554916`
Commit: [`80dcca84ae2b8fa2b9192883cd46a47b700b0b74`](https://github.com/NixOS/nixpkgs/commit/80dcca84ae2b8fa2b9192883cd46a47b700b0b74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80dcca84ae2b8fa2b9192883cd46a47b700b0b74..pull/554916/head))
Merge: [`6bfdc829fd0bb30d19e509172d934d5984d941fb`](https://github.com/NixOS/nixpkgs/commit/6bfdc829fd0bb30d19e509172d934d5984d941fb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41906383799/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ninmc0i48bb8nl6s7icyflp94ck363f6-yandex-cloud-1.43.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pm8pzp7l8h0vbl9qwxwgwy35h2n0xirg-yandex-cloud-1.43.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/za1qvv1kmlcxqcfk89vgpbmxk0qryb1z-yandex-cloud-1.43.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yandex-cloud
