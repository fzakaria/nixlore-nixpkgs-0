From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: 1.27.2 -> 1.27.4
Date: Tue, 20 Oct 2026 05:22:32 +0000
Message-ID: <574790.c6284034456@nixpkgs.nixlore.dev>
In-Reply-To: <574790@nixpkgs.nixlore.dev>
References: <574790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574790#issuecomment-6284034456
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574790`
Commit: [`e6106723dd42157abdb09de76749a99101fcf7d2`](https://github.com/NixOS/nixpkgs/commit/e6106723dd42157abdb09de76749a99101fcf7d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6106723dd42157abdb09de76749a99101fcf7d2..pull/574790/head))
Merge: [`51e3c8e207d78466c7686259d83a5c6cc5762902`](https://github.com/NixOS/nixpkgs/commit/51e3c8e207d78466c7686259d83a5c6cc5762902)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39373927952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92j62r85jq9ddin8514gp69ci8djqg7z-coroot-1.27.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3z6x09wms53lj5hxlscsq0wsli32qgf-coroot-1.27.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zl9cwa6kpxasi0wmgv3cdazckaz0vvp5-coroot-1.27.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coroot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coroot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- coroot
