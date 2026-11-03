From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spruce: 1.35.23 -> 1.35.24
Date: Tue, 03 Nov 2026 04:21:29 +0000
Message-ID: <582443.c6595375063@nixpkgs.nixlore.dev>
In-Reply-To: <582443@nixpkgs.nixlore.dev>
References: <582443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582443#issuecomment-6595375063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582443`
Commit: [`f40fe0a43849dd7ac16caebfe8821871de467a4a`](https://github.com/NixOS/nixpkgs/commit/f40fe0a43849dd7ac16caebfe8821871de467a4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f40fe0a43849dd7ac16caebfe8821871de467a4a..pull/582443/head))
Merge: [`b47bd2c6062f646069bfebf29cf3529077ac7018`](https://github.com/NixOS/nixpkgs/commit/b47bd2c6062f646069bfebf29cf3529077ac7018)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576909620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7iq1aj51hsf6mmsq34k82ms7ggbhx8g9-spruce-1.35.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7l9bkfysdxv9lydp4xds8wmnb8xbhry-spruce-1.35.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spruce

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spruce

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- spruce
