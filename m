From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: 1.13.1 -> 1.13.3
Date: Fri, 23 Oct 2026 07:10:30 +0000
Message-ID: <556156.c6359543467@nixpkgs.nixlore.dev>
In-Reply-To: <556156@nixpkgs.nixlore.dev>
References: <556156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556156#issuecomment-6359543467
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556156`
Commit: [`e1afdea9d53fdffba669550966a7c32ddf3ad7ef`](https://github.com/NixOS/nixpkgs/commit/e1afdea9d53fdffba669550966a7c32ddf3ad7ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1afdea9d53fdffba669550966a7c32ddf3ad7ef..pull/556156/head))
Merge: [`8003cb5f47322213d6d12c6b65b6e2e522c63241`](https://github.com/NixOS/nixpkgs/commit/8003cb5f47322213d6d12c6b65b6e2e522c63241)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39911430762/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73z4f5qgdkiq6mmyvl7am4b7hi8v8v2k-fedistar-1.13.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4v3s2dc6nsvyxpnghh9n0qyfsdk89vw-fedistar-1.13.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fedistar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fedistar

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fedistar
