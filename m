From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: 2.9.1 -> 2.9.4
Date: Fri, 23 Oct 2026 07:09:47 +0000
Message-ID: <555571.c6359532657@nixpkgs.nixlore.dev>
In-Reply-To: <555571@nixpkgs.nixlore.dev>
References: <555571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555571#issuecomment-6359532657
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555571`
Commit: [`07176278248442f9759cf3ed3a46aba9c22098e0`](https://github.com/NixOS/nixpkgs/commit/07176278248442f9759cf3ed3a46aba9c22098e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07176278248442f9759cf3ed3a46aba9c22098e0..pull/555571/head))
Merge: [`64b805ad935347e65a22c0a78c66876968163ab5`](https://github.com/NixOS/nixpkgs/commit/64b805ad935347e65a22c0a78c66876968163ab5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39915653372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2kmxbdjk2fc07251yijqdyhgr4as2acs-mysqltuner-2.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gllss1yrxk91rm5j27l3fv8v4wjjlkv-mysqltuner-2.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4ygjl4cs4bn4mx15cx0y3s5p78sf04c-mysqltuner-2.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mysqltuner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mysqltuner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mysqltuner
