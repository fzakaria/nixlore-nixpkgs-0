From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deploy-rs: 0-unstable-2026-10-07 -> 1.0.0
Date: Sun, 25 Oct 2026 01:14:48 +0000
Message-ID: <576310.c6391823080@nixpkgs.nixlore.dev>
In-Reply-To: <576310@nixpkgs.nixlore.dev>
References: <576310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576310#issuecomment-6391823080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576310`
Commit: [`b0fc8fdf9381066a580f2405926ffe9445d78163`](https://github.com/NixOS/nixpkgs/commit/b0fc8fdf9381066a580f2405926ffe9445d78163) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0fc8fdf9381066a580f2405926ffe9445d78163..pull/576310/head))
Merge: [`206242e17f1c3fe626959f67a9ada9c76b953de1`](https://github.com/NixOS/nixpkgs/commit/206242e17f1c3fe626959f67a9ada9c76b953de1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149056811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/na4815vjix5ak763yi026cmvxhwm82k3-deploy-rs-1.0.0-unstable-2026-10-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qylg6z4qlikxp83c959mppgfy3iv2zhf-deploy-rs-1.0.0-unstable-2026-10-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deploy-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deploy-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- deploy-rs
