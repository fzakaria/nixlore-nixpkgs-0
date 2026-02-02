From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: move override into package.nix
Date: Mon, 02 Feb 2026 01:14:26 +0000
Message-ID: <485692.c3832442284@nixpkgs.nixlore.dev>
In-Reply-To: <485692@nixpkgs.nixlore.dev>
References: <485692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485692#issuecomment-3832442284
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485692`
Commit: [`4c848c75668a02edef8950a42c3d0877fbe47da7`](https://github.com/NixOS/nixpkgs/commit/4c848c75668a02edef8950a42c3d0877fbe47da7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c848c75668a02edef8950a42c3d0877fbe47da7..pull/485692/head))
Merge: [`94eb7456c50c6701e8db1d63dae716e5fdbcff33`](https://github.com/NixOS/nixpkgs/commit/94eb7456c50c6701e8db1d63dae716e5fdbcff33)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/21573778487

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485692-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/cbsb7b142z2qk6r7ynnmrjfngn3qhalq-bitwuzla-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485692-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/gk1s63pik0scikkd2n68f3dqssndh5sn-bitwuzla-0.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485692-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/516w0wa4xfckbsc1fnv88yg1j3iwzz6y-bitwuzla-0.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485692-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/l8pb2cqr5bwh80q99m9jpc58ygh4xrw8-bitwuzla-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitwuzla

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bitwuzla

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bitwuzla

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bitwuzla
