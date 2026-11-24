From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 1.5.0 -> 2.0.2
Date: Tue, 24 Nov 2026 21:40:16 +0000
Message-ID: <592508.c7145236143@nixpkgs.nixlore.dev>
In-Reply-To: <592508@nixpkgs.nixlore.dev>
References: <592508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592508#issuecomment-7145236143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592508`
Commit: [`24f548a1ced43416be028ee5d61392c8bdf4459c`](https://github.com/NixOS/nixpkgs/commit/24f548a1ced43416be028ee5d61392c8bdf4459c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24f548a1ced43416be028ee5d61392c8bdf4459c..pull/592508/head))
Merge: [`a37a3cc2f8bd12337ad73815f2c577e3a868b1ee`](https://github.com/NixOS/nixpkgs/commit/a37a3cc2f8bd12337ad73815f2c577e3a868b1ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45491232613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n97v096m93vghxwqlaxscly3gqycdh62-unison-code-manager-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gd4sfnp4ik37g0zmdky6045smfjw80d-unison-code-manager-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c4s875v7p15z0g7d887lg7m3fr1lmj6m-unison-code-manager-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unison-ucm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unison-ucm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unison-ucm
