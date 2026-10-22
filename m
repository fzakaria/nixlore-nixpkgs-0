From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caf: 1.1.0 -> 1.2.0
Date: Thu, 22 Oct 2026 01:34:58 +0000
Message-ID: <566893.c6330540400@nixpkgs.nixlore.dev>
In-Reply-To: <566893@nixpkgs.nixlore.dev>
References: <566893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566893#issuecomment-6330540400
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566893`
Commit: [`44f8bc999c65a3a26cbcdc166d4f8b4d524c4720`](https://github.com/NixOS/nixpkgs/commit/44f8bc999c65a3a26cbcdc166d4f8b4d524c4720) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44f8bc999c65a3a26cbcdc166d4f8b4d524c4720..pull/566893/head))
Merge: [`61331df3ebbbf13ed9e8b97b068634929eb0186e`](https://github.com/NixOS/nixpkgs/commit/61331df3ebbbf13ed9e8b97b068634929eb0186e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39705022471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxg2z2a5a6w7wxczdmlrpp198nmnn9x2-actor-framework-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iw0ap54d23pvhvbl8rjpfjhzfz35avps-actor-framework-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkq3x1g77pj0zq2nq1xkijg3q1nmjnr4-actor-framework-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- caf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- caf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- caf
