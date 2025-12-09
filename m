From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rmg: 0.8.0 -> 0.8.8
Date: Tue, 09 Dec 2025 21:25:36 +0000
Message-ID: <452863.c3634343706@nixpkgs.nixlore.dev>
In-Reply-To: <452863@nixpkgs.nixlore.dev>
References: <452863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452863#issuecomment-3634343706
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452863`
Commit: [`492dd7be9d589a5a574aadc5b529672d215749b4`](https://github.com/NixOS/nixpkgs/commit/492dd7be9d589a5a574aadc5b529672d215749b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/492dd7be9d589a5a574aadc5b529672d215749b4..pull/452863/head))
Merge: [`d24c8aa830e306f9c32ca7a5fa261cbdb5d06e52`](https://github.com/NixOS/nixpkgs/commit/d24c8aa830e306f9c32ca7a5fa261cbdb5d06e52)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20078688781

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452863-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/azlch7d0iz9sm60q3y9jk2c1grdngqr0-rmg-0.8.8 \
  /nix/store/32nkjf19bqyhqi4gm80nbi4ic45vf2wv-rmg-0.8.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452863-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/r9lf3pdzxmdffdi2xlj97n8annnfgma0-rmg-0.8.8 \
  /nix/store/yh2hhq9ls1q938jxj4dzaqds4y6p5ckc-rmg-0.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rmg
- rmg-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rmg
- rmg-wayland

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
