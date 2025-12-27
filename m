From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.duckdb: fix staging -> master merging
Date: Sat, 27 Dec 2025 18:51:37 +0000
Message-ID: <474604.c3694156408@nixpkgs.nixlore.dev>
In-Reply-To: <474604@nixpkgs.nixlore.dev>
References: <474604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474604#issuecomment-3694156408
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474604  -p python3Packages.duckdb`
Commit: [`b6068625225184fd7f74f0583abc1bce84b43e98`](https://github.com/NixOS/nixpkgs/commit/b6068625225184fd7f74f0583abc1bce84b43e98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6068625225184fd7f74f0583abc1bce84b43e98..pull/474604/head))
Merge: [`a54f057248dbcd30154fd9c862a45ddd72f6b770`](https://github.com/NixOS/nixpkgs/commit/a54f057248dbcd30154fd9c862a45ddd72f6b770)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20542610375

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474604-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vwh15clr3sx5h7wg4xiavmbwk808qhyx-python3.13-duckdb-1.4.1 \
  /nix/store/fm2wqxr4ajks8wqyd3jggcii8958pq7c-python3.13-duckdb-1.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474604-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9a6xf4kdzs13l9x8yaw30k4nik03ras8-python3.13-duckdb-1.4.1 \
  /nix/store/pcfgsg1w0rn7p5vmh8p48sb3hqjl0lxf-python3.13-duckdb-1.4.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474604-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/brn2g68aj07wz6x491wf7vyphyw053gn-python3.13-duckdb-1.4.1 \
  /nix/store/s6isy6pdjw7rc94hjnbslldrh8ilxw37-python3.13-duckdb-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474604-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q2fwn1zmqyvszvw4gypy22mjgzr7j5vk-python3.13-duckdb-1.4.1 \
  /nix/store/685ipyf0zb9cznxhbm0z6b772vm9kcgc-python3.13-duckdb-1.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python3Packages.duckdb
- python3Packages.duckdb.dist (python3Packages.duckdb.dist.dist)
