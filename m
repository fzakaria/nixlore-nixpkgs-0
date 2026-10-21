From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: fix build with qt6.12
Date: Wed, 21 Oct 2026 16:09:53 +0000
Message-ID: <576793.c6320630224@nixpkgs.nixlore.dev>
In-Reply-To: <576793@nixpkgs.nixlore.dev>
References: <576793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576793#issuecomment-6320630224
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e7c69ec`](https://github.com/Defelo/nixpkgs-review-gha/commit/e7c69ecc5bc2c7746b6b9d374d53de12f0f3e254))

Command: `nixpkgs-review pr 576793`
Commit: [`caa35c536e7fe080acb5e6054e0f60a2959371b1`](https://github.com/NixOS/nixpkgs/commit/caa35c536e7fe080acb5e6054e0f60a2959371b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caa35c536e7fe080acb5e6054e0f60a2959371b1..pull/576793/head))
Merge: [`f3797377a778d96197a0cd9a3aea88fb826a585d`](https://github.com/NixOS/nixpkgs/commit/f3797377a778d96197a0cd9a3aea88fb826a585d)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/39600779232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/4h7v4vmrscmhf3wicsx5x87xviplzw49-mozc-2.30.5544.102 \
  /nix/store/iahd91pds5dklzmkswjik548394l4cm7-fcitx5-mozc-2.30.5544.102 \
  /nix/store/6lfymq97v1adcr8ywllmzp7ilc4gkhqg-mozc-2.30.5544.102 \
  /nix/store/yxr28l72141zj74gj2wplfxdjj6xrpqa-fcitx5-mozc-2.30.5544.102 \
  /nix/store/wlkqjgsipy0j6ss16lkfp01ky08arvgs-mozc-2.30.5544.102 \
  /nix/store/qyj5265y9pw98prfbf2ayfnnlix3s7ik-mozc-2.30.5544.102
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/vpf08c8zq1jzsbgfyh4izynhq4aff3c1-fcitx5-mozc-2.30.5544.102 \
  /nix/store/r7hg50g8ly50zw8jnjs2w79adgfdwvyi-mozc-2.30.5544.102 \
  /nix/store/mhjm7ygqhnllagkksd4cwzxll1394ihx-fcitx5-mozc-2.30.5544.102 \
  /nix/store/lc4jz05jvy2plyvn06jc3s0kg1qfi0f7-mozc-2.30.5544.102 \
  /nix/store/zkgsgcsfih9q8g4dzdc2hv4f01khz32h-mozc-2.30.5544.102 \
  /nix/store/lv9j73zsay1cdx0v3zxssag5kyzxgwnh-mozc-2.30.5544.102
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- fcitx5-mozc
- fcitx5-mozc-ut
- mozc
- mozc-ut
- ibus-engines.mozc-ut
- ibus-engines.mozc

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- fcitx5-mozc-ut
- fcitx5-mozc
- mozc
- mozc-ut
- ibus-engines.mozc-ut
- ibus-engines.mozc

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
