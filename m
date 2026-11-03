From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.fastmcp: disable failing tests"
Date: Tue, 03 Nov 2026 15:12:05 +0000
Message-ID: <580797.c6607474812@nixpkgs.nixlore.dev>
In-Reply-To: <580797@nixpkgs.nixlore.dev>
References: <580797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580797#issuecomment-6607474812
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 580797`
Commit: [`5c7a5e2cdc65289a703929551f7165d751365bee`](https://github.com/NixOS/nixpkgs/commit/5c7a5e2cdc65289a703929551f7165d751365bee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c7a5e2cdc65289a703929551f7165d751365bee..pull/580797/head))
Merge: [`f92e335e0e6d7c509edf25475af7c8bcae9ca367`](https://github.com/NixOS/nixpkgs/commit/f92e335e0e6d7c509edf25475af7c8bcae9ca367)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41660564241/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/wnyiiapa1b0bh9d74k5fxgb03n0bhgi7-mcp-nixos-3.0.2-dist \
  /nix/store/9b66qfpbxprb6r9asc326g6qv3l6kj1n-music-assistant-2.10.9 \
  /nix/store/bphfnsw939rnm4c407yim2ipcc4s1dip-python3.14-ha-mcp-9.0.0 \
  /nix/store/nzjs10h5vipybhswzshgvc8k47qly5ms-mcp-nixos-3.0.2 \
  /nix/store/vqakw8fsal1nbq4d7x24ashlz48kd73k-python3.14-homeassistant-ai-ha_mcp_tools-9.0.0 \
  /nix/store/4lzrhl354lzzhx2yhrb4nhir45idycpc-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/p1fyk4ah5blc4bcbfz3s3sa0cs81m1rq-homeassistant-test-litterrobot-2026.10.4 \
  /nix/store/szh547mdwn5ch6vbcs0d4ccrx507q2vr-music-assistant-2.10.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/w1raj3dd947mhyf7x9afx78ab72ad4ch-python3.14-ha-mcp-9.0.0-dist \
  /nix/store/52djm1dbfvcvlrdyxzix6v3l47p8z5xz-mcp-nixos-3.0.2 \
  /nix/store/fbvd17d6wnb82jskb7p886pz5ycp937d-music-assistant-2.10.9-dist \
  /nix/store/zsi3fdmzxkfvw57ckgf881mvrxvmh63n-homeassistant-test-litterrobot-2026.10.4 \
  /nix/store/dg9bj2jj418rlfyviwianb36mdf3lnbg-python3.14-ha-mcp-9.0.0 \
  /nix/store/wppbfh2a6v3lb9gk79l0j1ssvygn8a14-music-assistant-2.10.9 \
  /nix/store/y329m1a2qv2968ks4skdyrwnz2hd8h3f-mcp-nixos-3.0.2-dist \
  /nix/store/gmijfl73wpsbdfhbjifgrqk7h7yy5pzq-python3.14-homeassistant-ai-ha_mcp_tools-9.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- mcp-nixos
- tests.home-assistant-components.litterrobot
- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- tests.home-assistant-components.litterrobot
- music-assistant
