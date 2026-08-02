From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-nova: fix version, use finalAttrs
Date: Sun, 02 Aug 2026 01:23:19 +0000
Message-ID: <546502.c5154405882@nixpkgs.nixlore.dev>
In-Reply-To: <546502@nixpkgs.nixlore.dev>
References: <546502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546502#issuecomment-5154405882
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546502`
Commit: [`4f3cf8494a072efa7be68eaacba248aa06c8be05`](https://github.com/NixOS/nixpkgs/commit/4f3cf8494a072efa7be68eaacba248aa06c8be05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f3cf8494a072efa7be68eaacba248aa06c8be05..pull/546502/head))
Merge: [`4e16d3ed561a2495d5ce87243a9b11e4ca104448`](https://github.com/NixOS/nixpkgs/commit/4e16d3ed561a2495d5ce87243a9b11e4ca104448)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/30726841304/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/0kpp4zh2zfs57afsdwj7yb3z52v72j8s-sweet-nova-0-unstable-2023-09-30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/j9l6w8x2d9ss8m0p4xd1kvms4vymhjxn-sweet-nova-0-unstable-2023-09-30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/yvcbqkx4b78mj24a1i59fp8rws5mn02d-sweet-nova-0-unstable-2023-09-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sweet-nova

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sweet-nova

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sweet-nova
