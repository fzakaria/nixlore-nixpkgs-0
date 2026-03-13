From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.45.0 -> 0.46.0
Date: Fri, 13 Mar 2026 05:14:04 +0000
Message-ID: <498784.c4052765913@nixpkgs.nixlore.dev>
In-Reply-To: <498784@nixpkgs.nixlore.dev>
References: <498784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498784#issuecomment-4052765913
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498784`
Commit: [`94e7dbeba8eeee9b66bec6ae5653f7173cb11820`](https://github.com/NixOS/nixpkgs/commit/94e7dbeba8eeee9b66bec6ae5653f7173cb11820) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94e7dbeba8eeee9b66bec6ae5653f7173cb11820..pull/498784/head))
Merge: [`2fda421fa6dd9ad9ae2a04f0f198918b602da71d`](https://github.com/NixOS/nixpkgs/commit/2fda421fa6dd9ad9ae2a04f0f198918b602da71d)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23036979974

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498784-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/4gsq4shmyxa246wq1ydi3k0lgp60m9lq-kitty-0.46.0 \
  /nix/store/w40670zvs6qbr06f85nxkv694izg6cll-kitty-0.46.0-kitten \
  /nix/store/yz10vvj4iwxm4irqxjckclw5l9qy4w34-kitty-0.46.0-shell_integration \
  /nix/store/1imnsinp6lmzsfz97fkhrd96f8nbv3z3-kitty-0.46.0-terminfo
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498784-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cpcly6zy110nqp3a3z8dh9444pwn05nl-kitty-0.46.0 \
  /nix/store/qkfjf1c4ki21hr0ridpq6w01549zci3b-kitty-0.46.0-kitten \
  /nix/store/wqb89fwi9spyim9fq55myys748ifx4m6-kitty-0.46.0-shell_integration \
  /nix/store/3a5jxmqp9iz6zhggnrzs85szxjckzdg5-kitty-0.46.0-terminfo
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498784-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xsh08q5zzl7lwypi8i75danq3czxll40-kitty-0.46.0 \
  /nix/store/sl3f4c6cfzczgjhxp957h1hh2zjrkc21-kitty-0.46.0-kitten \
  /nix/store/s9g5caql26xr2hgwgvkr8xvzrhb203zg-kitty-0.46.0-shell_integration \
  /nix/store/h9ryy4bsi82sjd15ghn5nkhfhjg4p9iw-kitty-0.46.0-terminfo
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498784-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/nrqjvigf23j3vkiwd2j02rblagmmzcdd-kitty-0.46.0 \
  /nix/store/7sh6x8q6xlc07rlzswrwffcx29fjwld1-kitty-0.46.0-kitten \
  /nix/store/yqr9nbxzha9qyn7qxhy0nraa1vm6jrg0-kitty-0.46.0-shell_integration \
  /nix/store/898b582kgszm12m5ihljq964xyrc702x-kitty-0.46.0-terminfo
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
