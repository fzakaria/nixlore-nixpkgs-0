From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haveged: 1.9.26 -> 1.9.27
Date: Mon, 19 Oct 2026 03:39:11 +0000
Message-ID: <575823.c6259126947@nixpkgs.nixlore.dev>
In-Reply-To: <575823@nixpkgs.nixlore.dev>
References: <575823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575823#issuecomment-6259126947
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575823`
Commit: [`38d03afaa1a41b63e4b1b646b8e934ea40983c5b`](https://github.com/NixOS/nixpkgs/commit/38d03afaa1a41b63e4b1b646b8e934ea40983c5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38d03afaa1a41b63e4b1b646b8e934ea40983c5b..pull/575823/head))
Merge: [`9eb784b28d201c4b50d22757724de90cd6a5a62a`](https://github.com/NixOS/nixpkgs/commit/9eb784b28d201c4b50d22757724de90cd6a5a62a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39195435436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hn6jcxhpzw5alcz6nincgy1hb75vy3ym-haveged-1.9.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xygr0q763l2845dkpk7w54dpziaszw4-haveged-1.9.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- haveged

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- haveged

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
