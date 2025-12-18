From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 143.0.7499.146 -> 143.0.7499.169
Date: Thu, 18 Dec 2025 22:55:46 +0000
Message-ID: <472205.c3672605308@nixpkgs.nixlore.dev>
In-Reply-To: <472205@nixpkgs.nixlore.dev>
References: <472205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472205#issuecomment-3672605308
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472205`
Commit: [`076a6a427ba4522da12f936f77667910c2bc5955`](https://github.com/NixOS/nixpkgs/commit/076a6a427ba4522da12f936f77667910c2bc5955) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/076a6a427ba4522da12f936f77667910c2bc5955..pull/472205/head))
Merge: [`aa701d86885df317504bfd2fc1499970ec26e89d`](https://github.com/NixOS/nixpkgs/commit/aa701d86885df317504bfd2fc1499970ec26e89d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20353730400

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472205-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vd99df34lz06f4hs12dwv2ya22yzh0nb-google-chrome-143.0.7499.169 \
  /nix/store/z171c1fk39gw69irkqkr4qc2dgrb4m4f-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472205-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nlwpn99lx4b9qxml2w76g0v1bj9hiicn-google-chrome-143.0.7499.170 \
  /nix/store/2l7adkhij2hmlpzpd5gj2s500n2xxlzw-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472205-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f0ppvhjfqniyj85zg2dp75yrik3lbadg-google-chrome-143.0.7499.170 \
  /nix/store/yyc8isbkiibd8j40km4y4crrr1xapqg0-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
