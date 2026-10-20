From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaminpar: 3.7.3 -> 3.7.4
Date: Tue, 20 Oct 2026 05:09:36 +0000
Message-ID: <574862.c6283874016@nixpkgs.nixlore.dev>
In-Reply-To: <574862@nixpkgs.nixlore.dev>
References: <574862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574862#issuecomment-6283874016
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574862`
Commit: [`77c220938b257fa29ccb81fb275f14f2d12dd866`](https://github.com/NixOS/nixpkgs/commit/77c220938b257fa29ccb81fb275f14f2d12dd866) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77c220938b257fa29ccb81fb275f14f2d12dd866..pull/574862/head))
Merge: [`5df57a10affb55ffb459074bdb91ab86f043227b`](https://github.com/NixOS/nixpkgs/commit/5df57a10affb55ffb459074bdb91ab86f043227b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39371301129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3v6zjrqq8fhp66mrbj7h649ifsdsvmby-kaminpar-3.7.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4m8sbanrcsjnil3f4dh9fgbphy6z975-kaminpar-3.7.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pr8sdmks13556x8a0g9dp0w9d0is99ag-kaminpar-3.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaminpar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaminpar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kaminpar
