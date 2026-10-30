From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundry: 1.8.4 -> 1.8.6
Date: Fri, 30 Oct 2026 16:34:12 +0000
Message-ID: <574579.c6527967668@nixpkgs.nixlore.dev>
In-Reply-To: <574579@nixpkgs.nixlore.dev>
References: <574579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574579#issuecomment-6527967668
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574579`
Commit: [`65c40c84b4b730937bdf125eed7b645c6e2a14fe`](https://github.com/NixOS/nixpkgs/commit/65c40c84b4b730937bdf125eed7b645c6e2a14fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65c40c84b4b730937bdf125eed7b645c6e2a14fe..pull/574579/head))
Merge: [`0590362166353a4e4e003eb804b62cd69ffd5682`](https://github.com/NixOS/nixpkgs/commit/0590362166353a4e4e003eb804b62cd69ffd5682)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41082319441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1p494li3gbkrkpmk8kf8rk1bq05b589-foundry-1.8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d5ab4vw69i2bkp3jrr29xzbszhsxafkh-foundry-1.8.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/silvddf7p3qz4p3xnxcx3dfcrlw6c9xh-foundry-1.8.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- foundry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- foundry

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- foundry
