From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.23.3 -> 3.23.5
Date: Wed, 11 Nov 2026 14:02:59 +0000
Message-ID: <584794.c6797900484@nixpkgs.nixlore.dev>
In-Reply-To: <584794@nixpkgs.nixlore.dev>
References: <584794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584794#issuecomment-6797900484
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111140259.p-jKIOD8CrBzcCjSQZ6g4lbR00MuSKH9LAnYMvKOqAc@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584794`
Commit: [`7ddfae001da7b8ad21e9e4dcdb68bd4bc837930a`](https://github.com/NixOS/nixpkgs/commit/7ddfae001da7b8ad21e9e4dcdb68bd4bc837930a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ddfae001da7b8ad21e9e4dcdb68bd4bc837930a..pull/584794/head))
Merge: [`8a6a786818b0b72a6f67428871a5730f2f4c348f`](https://github.com/NixOS/nixpkgs/commit/8a6a786818b0b72a6f67428871a5730f2f4c348f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43033843147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xf9qdbcgyslf3psb1bwp7jid68jsl0p3-nomacs-3.23.4 \
  /nix/store/jnlrcic9z2lrvh25c9s9az0fz0jj67sk-nomacs-3.23.4-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55xwc8f0gi5zbahjvyamz08jlaaw9dkv-nomacs-3.23.4 \
  /nix/store/462zrmj90vwjxdc1fcm9pz2mh16fc4k3-nomacs-3.23.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nomacs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nomacs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nomacs
