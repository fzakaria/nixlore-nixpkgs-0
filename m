From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] genemichaels: add updateScript, switch to `fetchCrate`, 0.5.13 -> 0.8.5
Date: Tue, 09 Dec 2025 10:47:02 +0000
Message-ID: <455944.c3631557432@nixpkgs.nixlore.dev>
In-Reply-To: <455944@nixpkgs.nixlore.dev>
References: <455944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455944#issuecomment-3631557432
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455944`
Commit: [`842cff02d8e9c480e4e1fb616c2ce30ef738d49e`](https://github.com/NixOS/nixpkgs/commit/842cff02d8e9c480e4e1fb616c2ce30ef738d49e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/842cff02d8e9c480e4e1fb616c2ce30ef738d49e..pull/455944/head))
Merge: [`35f7db7bf75e8f39dd544fc1ed1d58e4bbb25ac2`](https://github.com/NixOS/nixpkgs/commit/35f7db7bf75e8f39dd544fc1ed1d58e4bbb25ac2)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20060376242

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455944-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/pvkjkl0rl508jamzad7zga0jvvzpgqrm-genemichaels-0.8.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455944-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/2d53l2cdggp5wz2y0vnq0mv1m4jbw7lq-genemichaels-0.8.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455944-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/c6wim2iaixmv51wy61rgay7a299y1wrp-genemichaels-0.8.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455944-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/2pra1ybw58yjpybs6ydh3nwmr30qd036-genemichaels-0.8.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- genemichaels

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- genemichaels

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- genemichaels

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- genemichaels
