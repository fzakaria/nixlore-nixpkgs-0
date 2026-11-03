From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tweag-credential-helper: 0.0.9 -> 1.0.1
Date: Tue, 03 Nov 2026 09:20:36 +0000
Message-ID: <581539.c6599852362@nixpkgs.nixlore.dev>
In-Reply-To: <581539@nixpkgs.nixlore.dev>
References: <581539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581539#issuecomment-6599852362
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581539`
Commit: [`e81f86dd183fa69041f66f858744c6f33cbd918d`](https://github.com/NixOS/nixpkgs/commit/e81f86dd183fa69041f66f858744c6f33cbd918d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e81f86dd183fa69041f66f858744c6f33cbd918d..pull/581539/head))
Merge: [`3033aeaada82f41734514f89e84269ca47ed57b1`](https://github.com/NixOS/nixpkgs/commit/3033aeaada82f41734514f89e84269ca47ed57b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41608279579/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycfhjadp05gw3hphs9741s0h1nbamiyq-tweag-credential-helper-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k75mkdpqsj226vkab33ri7dzlcvrcq1l-tweag-credential-helper-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7f5bxdrxjg78nyjfg6pp3m3avqz2ir8-tweag-credential-helper-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tweag-credential-helper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tweag-credential-helper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tweag-credential-helper
