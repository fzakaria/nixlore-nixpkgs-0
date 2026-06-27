From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamcontroller-streamdeck: 0.1.5 -> 0.1.7
Date: Sat, 27 Jun 2026 14:49:21 +0000
Message-ID: <536038.c4818518631@nixpkgs.nixlore.dev>
In-Reply-To: <536038@nixpkgs.nixlore.dev>
References: <536038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536038#issuecomment-4818518631
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536038`
Commit: [`3bc4f3bcad973fb4dd167ef8f76c901fcebed428`](https://github.com/NixOS/nixpkgs/commit/3bc4f3bcad973fb4dd167ef8f76c901fcebed428) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bc4f3bcad973fb4dd167ef8f76c901fcebed428..pull/536038/head))
Merge: [`e14515e210c1b242858b4121f3cfdd0a3de1139a`](https://github.com/NixOS/nixpkgs/commit/e14515e210c1b242858b4121f3cfdd0a3de1139a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28292348907/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2lzl561jmd9nk13fh22571c0jvsyjgdj-streamcontroller-1.5.0-beta.14 \
  /nix/store/y5l514xkf5dgqizyl56bgdq7nb7ikcx4-python3.14-streamcontroller-streamdeck-0.1.7 \
  /nix/store/2adpj0rz1qkhwn6cbg1480a7isbsq7g5-python3.13-streamcontroller-streamdeck-0.1.7-dist \
  /nix/store/ix34pf9hi9438mri9hpckl5p2ijfndpk-python3.13-streamcontroller-streamdeck-0.1.7 \
  /nix/store/kzxawa7cfr3ndj076lnsfqdlqbkjgr3l-python3.14-streamcontroller-streamdeck-0.1.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ma004sjk7a1brcdx8b72i53mllcfs8rd-python3.13-streamcontroller-streamdeck-0.1.7-dist \
  /nix/store/68mlrw38s326whgkbqdhbfbcm73vhv4d-python3.14-streamcontroller-streamdeck-0.1.7-dist \
  /nix/store/54qyjcvd7qpy1dl51m8cz4pld26qyp3i-python3.14-streamcontroller-streamdeck-0.1.7 \
  /nix/store/w184v8xl09bwfk77fri46v285j21bccq-python3.13-streamcontroller-streamdeck-0.1.7 \
  /nix/store/4pl1a4xbvcbx763amq468w3lklv070wn-streamcontroller-1.5.0-beta.14
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m2is7k67kmi5d9n134fjcyfpsva4brz8-python3.13-streamcontroller-streamdeck-0.1.7 \
  /nix/store/yq4y7fy3i0wkyz34nlp6x50y5v4wdm3v-python3.13-streamcontroller-streamdeck-0.1.7-dist \
  /nix/store/6lnb0skl0id0jcsjkx40hzzrn18jrnwr-python3.14-streamcontroller-streamdeck-0.1.7-dist \
  /nix/store/9qyz7y3i2yxa4civx205fh34h3j8ykz4-python3.14-streamcontroller-streamdeck-0.1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/277f8hrz9ivmm59d8q5pdx8fhwcp09z6-python3.14-streamcontroller-streamdeck-0.1.7-dist \
  /nix/store/wcd13n50x8nnmr0ak2r0g89y0rxi0xrk-python3.13-streamcontroller-streamdeck-0.1.7 \
  /nix/store/pg26nfi6y66bcqnvz50ypyr25yk8x4by-python3.14-streamcontroller-streamdeck-0.1.7 \
  /nix/store/gj2b4qa1bvbh28k3qli79cak63ayipba-python3.13-streamcontroller-streamdeck-0.1.7-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.streamcontroller-streamdeck
- python314Packages.streamcontroller-streamdeck
- streamcontroller

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.streamcontroller-streamdeck
- python314Packages.streamcontroller-streamdeck
- streamcontroller

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.streamcontroller-streamdeck
- python314Packages.streamcontroller-streamdeck

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.streamcontroller-streamdeck
- python314Packages.streamcontroller-streamdeck
