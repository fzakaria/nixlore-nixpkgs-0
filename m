From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinniped: 0.47.0 -> 0.48.0
Date: Sat, 14 Nov 2026 23:57:37 +0000
Message-ID: <588191.c6886223135@nixpkgs.nixlore.dev>
In-Reply-To: <588191@nixpkgs.nixlore.dev>
References: <588191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588191#issuecomment-6886223135
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588191`
Commit: [`ee277dc8cfc56193aae459ffb1087030e208da21`](https://github.com/NixOS/nixpkgs/commit/ee277dc8cfc56193aae459ffb1087030e208da21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee277dc8cfc56193aae459ffb1087030e208da21..pull/588191/head))
Merge: [`1a68e25f7dfe378fb0c29e14249a3033e05fee8b`](https://github.com/NixOS/nixpkgs/commit/1a68e25f7dfe378fb0c29e14249a3033e05fee8b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43654795621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jq1jzgc4s35ci9xjbrynnckykq4aw9i5-pinniped-0.48.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrzx2pxcb6zvy4m66wxwcpvvxkzmpsdy-pinniped-0.48.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwygry3sb0hszg28f3a50sv9zy33xl1r-pinniped-0.48.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pinniped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pinniped

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pinniped
