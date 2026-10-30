From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guesswidth: 0.5.0 -> 0.6.0
Date: Fri, 30 Oct 2026 07:47:27 +0000
Message-ID: <579948.c6517654018@nixpkgs.nixlore.dev>
In-Reply-To: <579948@nixpkgs.nixlore.dev>
References: <579948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579948#issuecomment-6517654018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579948`
Commit: [`76c0609cd0e292664aebb2fe55a7f0483627a9df`](https://github.com/NixOS/nixpkgs/commit/76c0609cd0e292664aebb2fe55a7f0483627a9df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76c0609cd0e292664aebb2fe55a7f0483627a9df..pull/579948/head))
Merge: [`5da1bb5a37ee49e0cc72f9362c3de7f8102f15a0`](https://github.com/NixOS/nixpkgs/commit/5da1bb5a37ee49e0cc72f9362c3de7f8102f15a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41021137909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svny7d69sw8pxzy0fgp0w95a7b431a4g-guesswidth-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ny5c21181hc61xscrl2xjyinj3z5ax0-guesswidth-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ymmzb95kjkac1yxyh1441k2j1rpbb3v-guesswidth-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- guesswidth

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- guesswidth

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- guesswidth
