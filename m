From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-fsm-2: 4.2.4 -> 4.3.0
Date: Tue, 17 Nov 2026 07:37:19 +0000
Message-ID: <588416.c6941838106@nixpkgs.nixlore.dev>
In-Reply-To: <588416@nixpkgs.nixlore.dev>
References: <588416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588416#issuecomment-6941838106
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117073719.K9053Rk6nvmZEYZ31lvOvbiZnpf-tmOwl452O7Hm1o0@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588416`
Commit: [`8f562d2337a1c086c8be88abfb75eee2f2eb39dd`](https://github.com/NixOS/nixpkgs/commit/8f562d2337a1c086c8be88abfb75eee2f2eb39dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f562d2337a1c086c8be88abfb75eee2f2eb39dd..pull/588416/head))
Merge: [`5aa6de02528bc63ff67f71d04ab1efeef4b2941c`](https://github.com/NixOS/nixpkgs/commit/5aa6de02528bc63ff67f71d04ab1efeef4b2941c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44030446090/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5rlpbyfa4lfv8dp8xxss7kfkpj7wnqk-python3.14-django-fsm-2-4.3.0-dist \
  /nix/store/m6v4m8hkr8l9srs51l54hyjhvi35vaby-python3.14-django-fsm-2-4.3.0 \
  /nix/store/x1zbsm8jc273vwi3yp4hxqs2h7y1ps3a-python3.13-django-fsm-2-4.3.0 \
  /nix/store/4dd0kqnkl0a5p14n9f8qsn0ph33gw8sr-python3.13-django-fsm-2-4.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7ahs0g03bs8snmgmk0ydwh830nq0r4g-python3.13-django-fsm-2-4.3.0 \
  /nix/store/bva8pf4a22f5rmqpg2v5aba45w815niq-python3.14-django-fsm-2-4.3.0-dist \
  /nix/store/hd3qz99z470gk66f8vgs7rrkdxq5790j-python3.14-django-fsm-2-4.3.0 \
  /nix/store/qsw6y9c4pddw36587j0q63lczdd85kdn-python3.13-django-fsm-2-4.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/km2f0x7nqxgmpzq1f9qiqf85yvsrkbmx-python3.13-django-fsm-2-4.3.0 \
  /nix/store/c893z5wls4vrcfiaip5bzm2m3l3cq4in-python3.14-django-fsm-2-4.3.0-dist \
  /nix/store/px01yjklc9913s6xmlp8vffa9pkvfch3-python3.14-django-fsm-2-4.3.0 \
  /nix/store/39h9p9nw8gpj9zdbki4hdbsr0ncjnblm-python3.13-django-fsm-2-4.3.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- inventree

  :white_check_mark: 2 packages built:

- python314Packages.django-fsm-2
- python313Packages.django-fsm-2

---
### `aarch64-linux`

  :x: 1 package failed to build:

- inventree

  :white_check_mark: 2 packages built:

- python314Packages.django-fsm-2
- python313Packages.django-fsm-2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-fsm-2
- python314Packages.django-fsm-2
