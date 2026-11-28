From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] lutris: provide XKB data for the PCSX2 AppImage
Date: Sat, 28 Nov 2026 05:27:03 +0000
Message-ID: <594201.c7234676786@nixpkgs.nixlore.dev>
In-Reply-To: <594201@nixpkgs.nixlore.dev>
References: <594201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594201#issuecomment-7234676786
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594201`
Commit: [`6e994dfce46973897843bee53350b5309cc12f5c`](https://github.com/NixOS/nixpkgs/commit/6e994dfce46973897843bee53350b5309cc12f5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e994dfce46973897843bee53350b5309cc12f5c..pull/594201/head))
Merge: [`7917de732570b612d242582489f31acfec983cbf`](https://github.com/NixOS/nixpkgs/commit/7917de732570b612d242582489f31acfec983cbf)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/46111952569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/k30m8rvfvlf4hzz7qcy57s75d6vsns03-lutris-0.5.23 \
  /nix/store/vy5bwm1npqwsbygm271g7wy6s2imqi21-lutris-0.5.23
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- lutris-free
- lutris
