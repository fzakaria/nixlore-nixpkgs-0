From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triforce-lv2: 0.3.2 -> 0.4.0
Date: Tue, 20 Oct 2026 15:29:42 +0000
Message-ID: <572864.c6294557176@nixpkgs.nixlore.dev>
In-Reply-To: <572864@nixpkgs.nixlore.dev>
References: <572864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572864#issuecomment-6294557176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572864`
Commit: [`e1771f5a5d2e85a096c5a216d8ee4994ba32bf86`](https://github.com/NixOS/nixpkgs/commit/e1771f5a5d2e85a096c5a216d8ee4994ba32bf86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1771f5a5d2e85a096c5a216d8ee4994ba32bf86..pull/572864/head))
Merge: [`bfc07a08525120c8cc8090d5efda78f73252434b`](https://github.com/NixOS/nixpkgs/commit/bfc07a08525120c8cc8090d5efda78f73252434b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39447339849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6a3vy9rvbxfx5m8agvrjqjvk128rdz6a-triforce-lv2-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/frx3x6sl0h23n7qc0v3fv9hji2b366z9-triforce-lv2-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- triforce-lv2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- triforce-lv2

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
