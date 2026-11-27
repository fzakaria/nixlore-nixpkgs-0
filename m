From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: 0.9.0 -> 0.10.0
Date: Fri, 27 Nov 2026 05:12:16 +0000
Message-ID: <593649.c7210436719@nixpkgs.nixlore.dev>
In-Reply-To: <593649@nixpkgs.nixlore.dev>
References: <593649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593649#issuecomment-7210436719
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593649`
Commit: [`23e8e825e664a5d0a31387f4cffa726c38549d3e`](https://github.com/NixOS/nixpkgs/commit/23e8e825e664a5d0a31387f4cffa726c38549d3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23e8e825e664a5d0a31387f4cffa726c38549d3e..pull/593649/head))
Merge: [`2cc26de398759867d68b83cd898142e326305eb7`](https://github.com/NixOS/nixpkgs/commit/2cc26de398759867d68b83cd898142e326305eb7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942988905/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7wchybl8qblrx7zzqnk2xf3rlwap9mz-cargo-feature-combinations-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngnca4nlyshclz7l6f6p2wdiisxyb0h3-cargo-feature-combinations-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hx5a38akgmvndwa89yczrf2b80y0ck7-cargo-feature-combinations-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-feature-combinations

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-feature-combinations

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-feature-combinations
