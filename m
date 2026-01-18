From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lurk: fix aarch64 build
Date: Sun, 18 Jan 2026 18:14:43 +0000
Message-ID: <481378.c3765565729@nixpkgs.nixlore.dev>
In-Reply-To: <481378@nixpkgs.nixlore.dev>
References: <481378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481378#issuecomment-3765565729
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481378`
Commit: [`3f61fb528c72106048727a2ecc06eb0730f9f2e1`](https://github.com/NixOS/nixpkgs/commit/3f61fb528c72106048727a2ecc06eb0730f9f2e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f61fb528c72106048727a2ecc06eb0730f9f2e1..pull/481378/head))
Merge: [`33c935412d4780b2fad002f03cd8ec522e030a3f`](https://github.com/NixOS/nixpkgs/commit/33c935412d4780b2fad002f03cd8ec522e030a3f)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/21116260780

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481378-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/kmcy53aslimcadl4hjwx2ya4snds9wgf-lurk-0.3.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481378-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/iw5p82cran5871r3sh72izivrv2pjldj-lurk-0.3.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lurk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lurk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
