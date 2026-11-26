From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] lutris-unwrapped: 0.5.22 -> 0.5.23
Date: Thu, 26 Nov 2026 16:42:12 +0000
Message-ID: <593707.c7197987898@nixpkgs.nixlore.dev>
In-Reply-To: <593707@nixpkgs.nixlore.dev>
References: <593707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593707#issuecomment-7197987898
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593707`
Commit: [`4589f9d06cbda8bbf794ec15bd8c3914105856db`](https://github.com/NixOS/nixpkgs/commit/4589f9d06cbda8bbf794ec15bd8c3914105856db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4589f9d06cbda8bbf794ec15bd8c3914105856db..pull/593707/head))
Merge: [`261cd42f59c09b95a52f262d49dfbb7008f68319`](https://github.com/NixOS/nixpkgs/commit/261cd42f59c09b95a52f262d49dfbb7008f68319)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/45860741207/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/5w2f6iphgnkjnyfzxd8bh0j9yrld97sp-lutris-0.5.23 \
  /nix/store/k2nf0rmq0ninsss11srrklpx9sg0b0gw-lutris-unwrapped-0.5.23 \
  /nix/store/a1c5dl4541whkxmsv3nkbwax31m1iyiy-lutris-0.5.23
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- lutris-unwrapped
- lutris
- lutris-free
