From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-proxy: use mcp_1
Date: Sun, 25 Oct 2026 23:32:45 +0000
Message-ID: <578877.c6404931126@nixpkgs.nixlore.dev>
In-Reply-To: <578877@nixpkgs.nixlore.dev>
References: <578877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578877#issuecomment-6404931126
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 578877`
Commit: [`bc0fdd1e2b3f808acbf11d32b1842837f1c52d4b`](https://github.com/NixOS/nixpkgs/commit/bc0fdd1e2b3f808acbf11d32b1842837f1c52d4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc0fdd1e2b3f808acbf11d32b1842837f1c52d4b..pull/578877/head))
Merge: [`af79fcf5eb34dfb2cc71116e2410e2c3f3cc8dd7`](https://github.com/NixOS/nixpkgs/commit/af79fcf5eb34dfb2cc71116e2410e2c3f3cc8dd7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40244987272/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/d3rgcbpy1g0girm425rh0j1qb8sgb0pl-mcp-proxy-0.13.0 \
  /nix/store/07arrsxl5yzx4pid1hw1fkgl2wypvx19-mcp-proxy-0.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/vfds1kipil4w2h0kr5qmx85x6jw18v5w-mcp-proxy-0.13.0-dist \
  /nix/store/4psq345vkdqr7ris5j6hj5nrjwxvix5j-mcp-proxy-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/p66dlcc56fvq4kjpp0gmxmqsvp5fzlba-mcp-proxy-0.13.0-dist \
  /nix/store/yr31zc59w2x16da0y6fgishch9wbma65-mcp-proxy-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mcp-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mcp-proxy

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mcp-proxy
