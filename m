From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jive: 7.46 -> 8.1
Date: Fri, 30 Oct 2026 08:49:35 +0000
Message-ID: <579646.c6518828474@nixpkgs.nixlore.dev>
In-Reply-To: <579646@nixpkgs.nixlore.dev>
References: <579646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579646#issuecomment-6518828474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579646`
Commit: [`34cd51157cf2376ef792fd2b2053f591f44e7b8c`](https://github.com/NixOS/nixpkgs/commit/34cd51157cf2376ef792fd2b2053f591f44e7b8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34cd51157cf2376ef792fd2b2053f591f44e7b8c..pull/579646/head))
Merge: [`fba3546127fa65c096a1c5cfa50866e31b5a53bf`](https://github.com/NixOS/nixpkgs/commit/fba3546127fa65c096a1c5cfa50866e31b5a53bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41027807939/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/466iprk8lj70pjipmdaxw797icsbm0a5-jive-8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1aj97rcc3jaz7vcl0rbf84prfd60qp01-jive-8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1l58id8v8kyqf1ihs688c6xv4dp05s3-jive-8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jive

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jive

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jive
