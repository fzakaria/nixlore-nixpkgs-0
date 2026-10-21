From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDictsChromium.de-de: 145.0.7632.45 -> 155.0.8059.84
Date: Wed, 21 Oct 2026 22:26:50 +0000
Message-ID: <567743.c6327922875@nixpkgs.nixlore.dev>
In-Reply-To: <567743@nixpkgs.nixlore.dev>
References: <567743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567743#issuecomment-6327922875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567743`
Commit: [`99e83439fa81bf72d5880358a807cf21e8169ae7`](https://github.com/NixOS/nixpkgs/commit/99e83439fa81bf72d5880358a807cf21e8169ae7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99e83439fa81bf72d5880358a807cf21e8169ae7..pull/567743/head))
Merge: [`99f3d41cfe100625f817ec93dbc4c59062014583`](https://github.com/NixOS/nixpkgs/commit/99f3d41cfe100625f817ec93dbc4c59062014583)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39686097041/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ghrih3v08br55nazv7dhs9nl4m7vhvq9-hunspell-dict-fr-fr-chromium-155.0.8059.84 \
  /nix/store/vkqjwyvxzw91z96hcxvr4grgh9nld741-hunspell-dict-de-de-chromium-155.0.8059.84 \
  /nix/store/h60hjzc337n3hcry7lc0vk0vcv4y0fff-hunspell-dict-sv-se-chromium-155.0.8059.84
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pn6ic4mm3w0bgryqgpk3zwzf5psn11rs-hunspell-dict-de-de-chromium-155.0.8059.84 \
  /nix/store/gq94wdz0nvdsh386sd0q2kzrp016zhp1-hunspell-dict-fr-fr-chromium-155.0.8059.84 \
  /nix/store/x6l7ihrq8vmsya2gvm04phnfb43s6ny1-hunspell-dict-sv-se-chromium-155.0.8059.84
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0w24dhfp8s3w8xx64s72665i2pp2f38-hunspell-dict-de-de-chromium-155.0.8059.84 \
  /nix/store/dh5j4fysk5s9n1a5czgxq1qbpxas2z65-hunspell-dict-sv-se-chromium-155.0.8059.84 \
  /nix/store/746106vs6wr23vd7lzfgg4ijnq6mlivm-hunspell-dict-fr-fr-chromium-155.0.8059.84
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- hunspellDictsChromium.en-us (hunspellDictsChromium.en_GB, hunspellDictsChromium.en_US)
- hunspellDictsChromium.en-gb
- zapzap

  :white_check_mark: 3 packages built:

- hunspellDictsChromium.de-de (hunspellDictsChromium.de_DE)
- hunspellDictsChromium.fr-fr (hunspellDictsChromium.fr_FR)
- hunspellDictsChromium.sv-se (hunspellDictsChromium.sv_SE)

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- hunspellDictsChromium.en-us (hunspellDictsChromium.en_GB, hunspellDictsChromium.en_US)
- hunspellDictsChromium.en-gb
- zapzap

  :white_check_mark: 3 packages built:

- hunspellDictsChromium.de-de (hunspellDictsChromium.de_DE)
- hunspellDictsChromium.fr-fr (hunspellDictsChromium.fr_FR)
- hunspellDictsChromium.sv-se (hunspellDictsChromium.sv_SE)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- hunspellDictsChromium.en-gb
- hunspellDictsChromium.en-us (hunspellDictsChromium.en_GB, hunspellDictsChromium.en_US)

  :white_check_mark: 3 packages built:

- hunspellDictsChromium.de-de (hunspellDictsChromium.de_DE)
- hunspellDictsChromium.fr-fr (hunspellDictsChromium.fr_FR)
- hunspellDictsChromium.sv-se (hunspellDictsChromium.sv_SE)
