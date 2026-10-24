From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgreen: 1.6.5 -> 1.7.0
Date: Sat, 24 Oct 2026 21:50:08 +0000
Message-ID: <539231.c6389964952@nixpkgs.nixlore.dev>
In-Reply-To: <539231@nixpkgs.nixlore.dev>
References: <539231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539231#issuecomment-6389964952
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539231 --eval local`
Commit: [`920a840dfa2e87a46517c6d67c34b8252c823d23`](https://github.com/NixOS/nixpkgs/commit/920a840dfa2e87a46517c6d67c34b8252c823d23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/920a840dfa2e87a46517c6d67c34b8252c823d23..pull/539231/head))
Merge: [`fb7e7a6bf279a848a26bbb6f2f507bd0e4d2dd2a`](https://github.com/NixOS/nixpkgs/commit/fb7e7a6bf279a848a26bbb6f2f507bd0e4d2dd2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40134918440/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89y0pv8gvm3wv7gjvy0lij26b99snahc-cgreen-1.7.0 \
  /nix/store/ma8zac5d8x784h3yi4pyd1jwxnl6l0bn-alan-3.0beta8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/scqjg5y36zn86hw3nj0r8zzz3j47kywy-alan-3.0beta8 \
  /nix/store/z0dh6c9bjhd2f2l2q7sga8rvbz1md6gq-cgreen-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x29dsf3rsd9qrmrdc93qjpdmdya6vsay-cgreen-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cgreen
- alan

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cgreen
- alan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cgreen
