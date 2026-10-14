From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.edge-tts: 7.2.8 -> 7.3.1
Date: Wed, 14 Oct 2026 19:11:03 +0000
Message-ID: <573916.c6176231582@nixpkgs.nixlore.dev>
In-Reply-To: <573916@nixpkgs.nixlore.dev>
References: <573916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573916#issuecomment-6176231582
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573916`
Commit: [`a9b3016673383b6e05f05be76b655a6f976c8035`](https://github.com/NixOS/nixpkgs/commit/a9b3016673383b6e05f05be76b655a6f976c8035) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9b3016673383b6e05f05be76b655a6f976c8035..pull/573916/head))
Merge: [`197d0c90319e4a0a90815f463959703134d45c63`](https://github.com/NixOS/nixpkgs/commit/197d0c90319e4a0a90815f463959703134d45c63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38620314160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vcncpw3ahwwp0n7lp5v1r7v7h7cwg25w-lue-0.5.0-dist \
  /nix/store/ab2z6nka9xfh53jdv2c6m43q1300y3n8-python3.14-edge-tts-7.3.1 \
  /nix/store/wrc5y4grrcw116h6c12zcag78jd0spa5-python3.13-edge-tts-7.3.1 \
  /nix/store/2hzphz7xc19fj6c8r7aijs6s01dzvlnb-lue-0.5.0 \
  /nix/store/8my20xlk1cgf5ygh9n38k46c4sfn5n79-python3.14-edge-tts-7.3.1-dist \
  /nix/store/97rj95fnx7v7qxighz9fg5pqmhl1hrya-python3.13-edge-tts-7.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0a6isdwv2n8a7dnc40c153xvfg8ara3-python3.14-edge-tts-7.3.1-dist \
  /nix/store/44lassicizzqg4xh1ccnfgqsrs0vnbi4-python3.13-edge-tts-7.3.1-dist \
  /nix/store/v7kl7w07815xgnkjd2s92m662dhnz0si-lue-0.5.0-dist \
  /nix/store/y2b455ma7a0vbj4lijma5l10wa26hr1p-lue-0.5.0 \
  /nix/store/ma5njvs4h35jfbvfd43698fii0250fx6-python3.13-edge-tts-7.3.1 \
  /nix/store/lkczc5qfx3cpfh9cmgcx0pilb7pjld8v-python3.14-edge-tts-7.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dqp1x9h64dg6b2dh5m10ijd53d03y3y-python3.14-edge-tts-7.3.1-dist \
  /nix/store/ag98nzmi2wza2pjd0hdkkxzqc391ijvy-python3.13-edge-tts-7.3.1-dist \
  /nix/store/dqjg0b6dyna40q9g0fqv361s8lqq3vq1-python3.13-edge-tts-7.3.1 \
  /nix/store/hydih5ym17blsr91y6wy1bmjy024ybrr-lue-0.5.0 \
  /nix/store/639b6zahl4xjk9462dbbmhrp0cqkmncj-lue-0.5.0-dist \
  /nix/store/7p1zja8k0klp8sqbjkqm283s0ardxvdh-python3.14-edge-tts-7.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.edge-tts
- python314Packages.edge-tts
- lue

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.edge-tts
- python314Packages.edge-tts
- lue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- lue
- python313Packages.edge-tts
- python314Packages.edge-tts
