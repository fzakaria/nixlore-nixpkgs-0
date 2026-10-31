From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-supergenpass: 0-unstable-2024-03-24 -> 0-unstable-2026-04-09
Date: Sat, 31 Oct 2026 08:07:17 +0000
Message-ID: <508263.c6540963304@nixpkgs.nixlore.dev>
In-Reply-To: <508263@nixpkgs.nixlore.dev>
References: <508263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508263#issuecomment-6540963304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 508263 --eval local`
Commit: [`5a3f11e514d87ae37cc3e4dce6d8116313d98200`](https://github.com/NixOS/nixpkgs/commit/5a3f11e514d87ae37cc3e4dce6d8116313d98200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a3f11e514d87ae37cc3e4dce6d8116313d98200..pull/508263/head))
Merge: [`5a27abe08f3cb9bc441c980bc740a1c7da24094b`](https://github.com/NixOS/nixpkgs/commit/5a27abe08f3cb9bc441c980bc740a1c7da24094b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180841780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvl1larfjiy3y564lchbyvy4ddcdpqi7-bash-supergenpass-0-unstable-2026-04-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aji2455crl9d6k20wfyqvpzxdx6niifa-bash-supergenpass-0-unstable-2026-04-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/947rc0z4kvszkr3h8ilnna740z6dvm9n-bash-supergenpass-0-unstable-2026-04-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bash-supergenpass

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bash-supergenpass

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bash-supergenpass
