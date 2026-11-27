From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktn-cli: 0.25.0 -> 0.25.1
Date: Fri, 27 Nov 2026 03:44:29 +0000
Message-ID: <593946.c7209233510@nixpkgs.nixlore.dev>
In-Reply-To: <593946@nixpkgs.nixlore.dev>
References: <593946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593946#issuecomment-7209233510
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593946`
Commit: [`44a1f55ad151175a2b4806bf880b94b3f3e00696`](https://github.com/NixOS/nixpkgs/commit/44a1f55ad151175a2b4806bf880b94b3f3e00696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44a1f55ad151175a2b4806bf880b94b3f3e00696..pull/593946/head))
Merge: [`97b3f0d12d4af58a32232d0e96dfe8553d9b9814`](https://github.com/NixOS/nixpkgs/commit/97b3f0d12d4af58a32232d0e96dfe8553d9b9814)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935251561/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gag3h1w7y7bzdkqsxj6pmbpqi6cy8wvg-cdktn-cli-0.25.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ibrrhcnlqr2ixa1azm1f0gzq8ggpnsw-cdktn-cli-0.25.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s6c727hh1a2sysbnki22wa9nvy40b6bj-cdktn-cli-0.25.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdktn-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdktn-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdktn-cli
