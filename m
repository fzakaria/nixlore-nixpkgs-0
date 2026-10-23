From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.65.6 -> 0.65.8
Date: Fri, 23 Oct 2026 06:17:31 +0000
Message-ID: <556675.c6358773873@nixpkgs.nixlore.dev>
In-Reply-To: <556675@nixpkgs.nixlore.dev>
References: <556675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556675#issuecomment-6358773873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556675`
Commit: [`9c5360b4773386e158828936d620c8a4c5f71fdf`](https://github.com/NixOS/nixpkgs/commit/9c5360b4773386e158828936d620c8a4c5f71fdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c5360b4773386e158828936d620c8a4c5f71fdf..pull/556675/head))
Merge: [`56f1903ef30015edf0a94a83e6cab4b375a3070b`](https://github.com/NixOS/nixpkgs/commit/56f1903ef30015edf0a94a83e6cab4b375a3070b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39910221304/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qsr98camkgl2504xfnj40g51z7iv1ks-metabase-0.64.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ip3dwbznbhkgf1kk1icbpn9irz7c0j65-metabase-0.64.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v05pdyxsrmidvchfh41f7lg6p6a2r12m-metabase-0.64.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metabase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metabase

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metabase
