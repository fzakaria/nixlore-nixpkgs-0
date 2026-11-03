From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mithril: 0.3.0 -> 0.4.0
Date: Tue, 03 Nov 2026 04:06:37 +0000
Message-ID: <582488.c6595181711@nixpkgs.nixlore.dev>
In-Reply-To: <582488@nixpkgs.nixlore.dev>
References: <582488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582488#issuecomment-6595181711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582488`
Commit: [`a958e0e99dbb94a8fcf4faf85c26c1ca911d9339`](https://github.com/NixOS/nixpkgs/commit/a958e0e99dbb94a8fcf4faf85c26c1ca911d9339) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a958e0e99dbb94a8fcf4faf85c26c1ca911d9339..pull/582488/head))
Merge: [`6eb05cf242a5e8c055f3be9b24ddebb8fc859822`](https://github.com/NixOS/nixpkgs/commit/6eb05cf242a5e8c055f3be9b24ddebb8fc859822)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575368430/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdkjdr0bfdfc2l4nsic6g8254nhsxw15-mithril-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cygm2xypmxg885av3nvxy4bvd2icy5fi-mithril-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05z2xarh67jwf930q4xqc3zfx1x1vsly-mithril-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mithril

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mithril

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mithril
