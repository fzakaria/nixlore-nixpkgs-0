From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skewrun: 1.1.1 -> 1.2.0
Date: Fri, 23 Oct 2026 17:19:10 +0000
Message-ID: <545770.c6370624470@nixpkgs.nixlore.dev>
In-Reply-To: <545770@nixpkgs.nixlore.dev>
References: <545770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545770#issuecomment-6370624470
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 545770`
Commit: [`67e941c90f5472fa406052e8eae299218019f131`](https://github.com/NixOS/nixpkgs/commit/67e941c90f5472fa406052e8eae299218019f131) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67e941c90f5472fa406052e8eae299218019f131..pull/545770/head))
Merge: [`b5ec48ff25bfeeb13031cd12fa7bfd0298a29398`](https://github.com/NixOS/nixpkgs/commit/b5ec48ff25bfeeb13031cd12fa7bfd0298a29398)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39993309585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4qqxxna4p3jggk0ry5n21ia9c0y90vs-skewrun-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kg206g7z74pgbpydk1bcqmlkpy0d2caq-skewrun-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i457ii4fp7k83ss4hrg6c80rgssg8qz5-skewrun-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- skewrun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- skewrun

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- skewrun
