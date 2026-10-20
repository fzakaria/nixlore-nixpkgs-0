From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peergos: 1.36.0 -> 1.38.0
Date: Tue, 20 Oct 2026 03:34:15 +0000
Message-ID: <575054.c6282714051@nixpkgs.nixlore.dev>
In-Reply-To: <575054@nixpkgs.nixlore.dev>
References: <575054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575054#issuecomment-6282714051
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575054`
Commit: [`90d78e7e5b3ac408c579064b518a184b28627fd7`](https://github.com/NixOS/nixpkgs/commit/90d78e7e5b3ac408c579064b518a184b28627fd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90d78e7e5b3ac408c579064b518a184b28627fd7..pull/575054/head))
Merge: [`dbe208793625e47f52e86015c2b0365dc076ba50`](https://github.com/NixOS/nixpkgs/commit/dbe208793625e47f52e86015c2b0365dc076ba50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39363365150/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjh4rwwyj0mzyj32yfdmlwnqfbfr1idd-peergos-1.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjm9lhcc37was00xyjmh51srjwp4r30j-peergos-1.38.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- peergos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- peergos

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
