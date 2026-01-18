From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-deadmansnitch: init at 1.0.1
Date: Sun, 18 Jan 2026 00:41:08 +0000
Message-ID: <480749.c3764537068@nixpkgs.nixlore.dev>
In-Reply-To: <480749@nixpkgs.nixlore.dev>
References: <480749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480749#issuecomment-3764537068
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480749`
Commit: [`3df153e900eb9f212419dc297409b12aef1ed5b2`](https://github.com/NixOS/nixpkgs/commit/3df153e900eb9f212419dc297409b12aef1ed5b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3df153e900eb9f212419dc297409b12aef1ed5b2..pull/480749/head))
Merge: [`98318e4d8a6835cd681546f40bfb1ddf59a5be20`](https://github.com/NixOS/nixpkgs/commit/98318e4d8a6835cd681546f40bfb1ddf59a5be20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21102935628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480749-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jgkph41w4msk409csxdqp72wlyy50r9b-mcp-deadmansnitch-1.0.1 \
  /nix/store/hq7zvyc1f3w1h2irphlahvsb1zwsg34s-mcp-deadmansnitch-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480749-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7294nqmf7kx3v6hrgnj63xlxw6yxqbkj-mcp-deadmansnitch-1.0.1 \
  /nix/store/b5yy3vbm93zdkz7fp6v8024v39h1n2l7-mcp-deadmansnitch-1.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480749-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy992w74794y7847861fmwam12sscgcj-mcp-deadmansnitch-1.0.1 \
  /nix/store/mkrmxsc61waw171a7yaid8m32ik68872-mcp-deadmansnitch-1.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mcp-deadmansnitch
- mcp-deadmansnitch.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mcp-deadmansnitch
- mcp-deadmansnitch.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mcp-deadmansnitch
- mcp-deadmansnitch.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mcp-deadmansnitch
- mcp-deadmansnitch.dist
