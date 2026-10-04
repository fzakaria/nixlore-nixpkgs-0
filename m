From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sun, 04 Oct 2026 06:03:11 +0000
Message-ID: <569651.c5977150206@nixpkgs.nixlore.dev>
In-Reply-To: <569651@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#issuecomment-5977150206
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 569651`
Commit: [`6bd5a311dbba15f91d936cff7fdd22b7f7053e5f`](https://github.com/NixOS/nixpkgs/commit/6bd5a311dbba15f91d936cff7fdd22b7f7053e5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bd5a311dbba15f91d936cff7fdd22b7f7053e5f..pull/569651/head))
Merge: [`d8e9a51a4997fc683147c794bb52e2d31a66d919`](https://github.com/NixOS/nixpkgs/commit/d8e9a51a4997fc683147c794bb52e2d31a66d919)

Triggered by @acid-bong (94849097)
Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/37181415386/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/935wn1gdjl0fbsamfpbs15hg9xgwx4aj-smart-wallpaper-0-unstable-2022-09-15 \
  /nix/store/a62piwv9zjchy3fqc7b0g8hrdijp3wdy-coretoppings-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/9ys1m6pxc4v7lax4m4cjjvknkq9pl4bp-coretoppings-5.0.0
```
---
### `x86_64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- redshift
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- CuboCore.coretoppings
- smart-wallpaper

---
### `aarch64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- redshift
:fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools
:white_check_mark: 1 package built:

- CuboCore.coretoppings

---
### `aarch64-darwin` (sandbox = true)
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- redshift
