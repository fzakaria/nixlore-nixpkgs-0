From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 147.0.7727.137 -> 148.0.7778.96
Date: Tue, 05 May 2026 22:30:47 +0000
Message-ID: <517037.c4383639952@nixpkgs.nixlore.dev>
In-Reply-To: <517037@nixpkgs.nixlore.dev>
References: <517037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517037#issuecomment-4383639952
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517037`
Commit: [`492ffbb3df7bf51443c285a95ed9a4dea74d20ab`](https://github.com/NixOS/nixpkgs/commit/492ffbb3df7bf51443c285a95ed9a4dea74d20ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/492ffbb3df7bf51443c285a95ed9a4dea74d20ab..pull/517037/head))
Merge: [`7cf55d6884cec77c56a58de50088b59493a5f074`](https://github.com/NixOS/nixpkgs/commit/7cf55d6884cec77c56a58de50088b59493a5f074)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25405670716

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517037-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8kmiwaj4rfkdjzzhfbjz36fyk509a4xg-google-chrome-148.0.7778.96 \
  /nix/store/jp9vgz7hxgqc4vmqcnq4d3698vfzbsps-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517037-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/swlwc98d9hmrlcrswffrjm2n2ibajn1j-google-chrome-148.0.7778.97 \
  /nix/store/9f54l3jgyh0cp8q2b0ijfrc9w5gw1gf9-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517037-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xfgiw5dybp36kq7p92gkbs28s7arxjm3-google-chrome-148.0.7778.97 \
  /nix/store/3c81lw3hxp5cywi5ivas397j0g0j5w7f-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
