From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lis: 2.1.11 -> 2.1.16
Date: Wed, 21 Oct 2026 23:29:40 +0000
Message-ID: <567307.c6328874878@nixpkgs.nixlore.dev>
In-Reply-To: <567307@nixpkgs.nixlore.dev>
References: <567307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567307#issuecomment-6328874878
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567307`
Commit: [`c8af38198f4b3fb6e51637ec1179d2cd13b98c65`](https://github.com/NixOS/nixpkgs/commit/c8af38198f4b3fb6e51637ec1179d2cd13b98c65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8af38198f4b3fb6e51637ec1179d2cd13b98c65..pull/567307/head))
Merge: [`715c739c400ffb9d5bdf3f48fe2e5b765b04e95a`](https://github.com/NixOS/nixpkgs/commit/715c739c400ffb9d5bdf3f48fe2e5b765b04e95a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39693220433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9977li424fbw1rpfkppyccs38wyvl2z-lis-2.1.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rsfrxgpcy4fckicnhq2d1amw1sl2gwsv-lis-2.1.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vx40lqkim9m9jnb54553gkn735an114-lis-2.1.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lis
