From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-check-updates: 23.1.0 -> 23.1.1
Date: Tue, 20 Oct 2026 16:21:05 +0000
Message-ID: <572660.c6295660933@nixpkgs.nixlore.dev>
In-Reply-To: <572660@nixpkgs.nixlore.dev>
References: <572660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572660#issuecomment-6295660933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572660`
Commit: [`b3d606f82519f6f3060db36802c5008eabbb1cd2`](https://github.com/NixOS/nixpkgs/commit/b3d606f82519f6f3060db36802c5008eabbb1cd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3d606f82519f6f3060db36802c5008eabbb1cd2..pull/572660/head))
Merge: [`f96159143f752e3b613ea8e24e21864c000084da`](https://github.com/NixOS/nixpkgs/commit/f96159143f752e3b613ea8e24e21864c000084da)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39455143586/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pg6n6hch2bzyy6jr95c02y6fpmqy98gs-npm-check-updates-23.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/123ibdmmvrsmhgw1lkh53zvlbfsfaafd-npm-check-updates-23.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wg5vv2626adxi8lirx9g8j2vi09kzi1w-npm-check-updates-23.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- npm-check-updates

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- npm-check-updates

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- npm-check-updates
