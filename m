From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 3.3.1 -> 3.4.0
Date: Tue, 24 Nov 2026 04:52:20 +0000
Message-ID: <592366.c7122414041@nixpkgs.nixlore.dev>
In-Reply-To: <592366@nixpkgs.nixlore.dev>
References: <592366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592366#issuecomment-7122414041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592366`
Commit: [`69a99270e41fc1c5f1e82fdbac6f4dc97cec72d6`](https://github.com/NixOS/nixpkgs/commit/69a99270e41fc1c5f1e82fdbac6f4dc97cec72d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69a99270e41fc1c5f1e82fdbac6f4dc97cec72d6..pull/592366/head))
Merge: [`1ca2b23c68f111f07f33aa3ed2e20890cc7dcaa8`](https://github.com/NixOS/nixpkgs/commit/1ca2b23c68f111f07f33aa3ed2e20890cc7dcaa8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326617008/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55ggl31ryf9fb6fi508rzzcbaqb5yqlj-qbs-3.4.0 \
  /nix/store/yj89yb8zrqnlb0i61aq8dmp755grml9l-tiled-1.12.2 \
  /nix/store/3rcbg4x0b6zhkv07y2qs4slh9r3lwlk6-tiled-1.12.2-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zg3g59g177zljjgpk20aanrcv6bm0c0h-qbs-3.4.0 \
  /nix/store/cdf3irf35i30aff4285pimn727iypvzp-tiled-1.12.2-dev \
  /nix/store/8gf3q6lxvnfq1yjhnsav7d5i5rph00zf-tiled-1.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69l89bsd41wabgkb3b3xjzqj70jd7s22-qbs-3.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- qbs
- tiled

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qbs
- tiled

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qbs
