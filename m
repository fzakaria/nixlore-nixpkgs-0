From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-compliance: 1.15.1 -> 1.16.0
Date: Thu, 12 Nov 2026 18:42:56 +0000
Message-ID: <586928.c6832679064@nixpkgs.nixlore.dev>
In-Reply-To: <586928@nixpkgs.nixlore.dev>
References: <586928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586928#issuecomment-6832679064
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586928`
Commit: [`d328fe5cac0cf13155cbdadab51e5da5dcca83c0`](https://github.com/NixOS/nixpkgs/commit/d328fe5cac0cf13155cbdadab51e5da5dcca83c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d328fe5cac0cf13155cbdadab51e5da5dcca83c0..pull/586928/head))
Merge: [`c7b2b06ca3c0b23c345f7c74d56feddb18d56b49`](https://github.com/NixOS/nixpkgs/commit/c7b2b06ca3c0b23c345f7c74d56feddb18d56b49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43276204810/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5xkkl284nlq29adn1miaxsg0gaxj262-terraform-compliance-1.16.0-dist \
  /nix/store/8nvdr833v81ylg9xjx56vkf0ph41vqna-terraform-compliance-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rcq39142zhq4lpsfylw8cfm60x9mkwkg-terraform-compliance-1.16.0 \
  /nix/store/i70mv9pknxyxc77ssgil0s36iss343x3-terraform-compliance-1.16.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5x4icbryw8ypsvcyldwvzn35hn5wdvnz-terraform-compliance-1.16.0-dist \
  /nix/store/djs05jzf0rxqchb1w9dq3mm9s5ll2k84-terraform-compliance-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-compliance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-compliance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-compliance
