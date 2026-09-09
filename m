From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-toys: 0.7.0 -> 0.8.0
Date: Wed, 09 Sep 2026 05:29:51 +0000
Message-ID: <561499.c5596318228@nixpkgs.nixlore.dev>
In-Reply-To: <561499@nixpkgs.nixlore.dev>
References: <561499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561499#issuecomment-5596318228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561499`
Commit: [`8b57795e58e14ed6f990e7f6554fe74d00cfd7f0`](https://github.com/NixOS/nixpkgs/commit/8b57795e58e14ed6f990e7f6554fe74d00cfd7f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b57795e58e14ed6f990e7f6554fe74d00cfd7f0..pull/561499/head))
Merge: [`ec0f2ed8efe40123163dd3bc10af5628c7a8a77c`](https://github.com/NixOS/nixpkgs/commit/ec0f2ed8efe40123163dd3bc10af5628c7a8a77c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/34314710772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7wk6l5ar4qhcblnbyx2hn0857pxcyci-terminal-toys-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfr5mb4h41c5p020qx5924wfps06sbrw-terminal-toys-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5aarwl1dhdfv20a6m4irbyzgyy1ndv0-terminal-toys-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terminal-toys

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terminal-toys

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terminal-toys
