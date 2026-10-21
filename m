From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verifpal: 1.6.1 -> 1.6.9
Date: Wed, 21 Oct 2026 08:59:13 +0000
Message-ID: <570481.c6312117283@nixpkgs.nixlore.dev>
In-Reply-To: <570481@nixpkgs.nixlore.dev>
References: <570481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570481#issuecomment-6312117283
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570481`
Commit: [`e42d617182ea9bbabfd2bcddf4e6af42dc0545ed`](https://github.com/NixOS/nixpkgs/commit/e42d617182ea9bbabfd2bcddf4e6af42dc0545ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e42d617182ea9bbabfd2bcddf4e6af42dc0545ed..pull/570481/head))
Merge: [`2a3682e156a5f4c850b272e2963758dffccfd907`](https://github.com/NixOS/nixpkgs/commit/2a3682e156a5f4c850b272e2963758dffccfd907)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39562861846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4klbsf9canifzxd588qj07sq417yl4xl-verifpal-1.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrlpwzk71a94wznfyzzbzhsgkshbgcqp-verifpal-1.6.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iylj01r4rx1dkyl53xy9izkf0shvkigj-verifpal-1.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- verifpal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- verifpal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- verifpal
