From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perplexity-mcp: 0-unstable-2026-10-17 -> 0-unstable-2026-10-21
Date: Fri, 30 Oct 2026 05:05:34 +0000
Message-ID: <580801.c6515439230@nixpkgs.nixlore.dev>
In-Reply-To: <580801@nixpkgs.nixlore.dev>
References: <580801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580801#issuecomment-6515439230
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580801`
Commit: [`bbcd2e5e2d74e33348d18f2bafcbae6c61b1fc35`](https://github.com/NixOS/nixpkgs/commit/bbcd2e5e2d74e33348d18f2bafcbae6c61b1fc35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbcd2e5e2d74e33348d18f2bafcbae6c61b1fc35..pull/580801/head))
Merge: [`ad5830ee2202994e4f7c4bb089d30110eccaf1fc`](https://github.com/NixOS/nixpkgs/commit/ad5830ee2202994e4f7c4bb089d30110eccaf1fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006125499/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxv4j0pk9jxcs9myr60awy8fzvpn5vr2-perplexity-mcp-0-unstable-2026-10-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nn9f2aklrwjaazld8l9ip9hcwr4k02mv-perplexity-mcp-0-unstable-2026-10-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg1wpih4qcjahqzz030q7hlaz5j9ayh3-perplexity-mcp-0-unstable-2026-10-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perplexity-mcp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- perplexity-mcp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- perplexity-mcp
