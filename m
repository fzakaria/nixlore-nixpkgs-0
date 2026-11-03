From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtop: 0.10.4 -> 0.10.5
Date: Tue, 03 Nov 2026 05:56:57 +0000
Message-ID: <582305.c6596595226@nixpkgs.nixlore.dev>
In-Reply-To: <582305@nixpkgs.nixlore.dev>
References: <582305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582305#issuecomment-6596595226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582305`
Commit: [`5a4e84fb2a7427a2f42f8c71ca65f4a417c34e0f`](https://github.com/NixOS/nixpkgs/commit/5a4e84fb2a7427a2f42f8c71ca65f4a417c34e0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a4e84fb2a7427a2f42f8c71ca65f4a417c34e0f..pull/582305/head))
Merge: [`6b1f884ce4df6bb877e8c09ed03081b7fac5ed52`](https://github.com/NixOS/nixpkgs/commit/6b1f884ce4df6bb877e8c09ed03081b7fac5ed52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585750757/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/drrq1frb6zsra32ig6xh938arz8qqw59-dtop-0.10.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwimfl7xrf63219a5x6cby7z6awy5cn3-dtop-0.10.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kq5psp7ka4dj0mz6hyczx5xmifqn83v9-dtop-0.10.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dtop
