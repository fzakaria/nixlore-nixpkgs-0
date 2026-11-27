From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-procps: 0.0.1-unstable-2026-10-29 -> 0.0.1-unstable-2026-11-25
Date: Fri, 27 Nov 2026 05:04:13 +0000
Message-ID: <593680.c7210323086@nixpkgs.nixlore.dev>
In-Reply-To: <593680@nixpkgs.nixlore.dev>
References: <593680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593680#issuecomment-7210323086
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593680`
Commit: [`1edf946fbdc9adf3e608d87f222a9d258eb27969`](https://github.com/NixOS/nixpkgs/commit/1edf946fbdc9adf3e608d87f222a9d258eb27969) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1edf946fbdc9adf3e608d87f222a9d258eb27969..pull/593680/head))
Merge: [`d3146e98bee6dcb4fbe7b6c86a0a92f05aa896a5`](https://github.com/NixOS/nixpkgs/commit/d3146e98bee6dcb4fbe7b6c86a0a92f05aa896a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942742004/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1w775h5r95awxrfap5m1n7vhvjwcp8a-uutils-procps-0.0.1-unstable-2026-11-25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wc3mnhqcy4nas9p22izi49bd5brv6icq-uutils-procps-0.0.1-unstable-2026-11-25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-procps

---
### `aarch64-linux`

  :x: 1 package failed to build:

- uutils-procps

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uutils-procps
