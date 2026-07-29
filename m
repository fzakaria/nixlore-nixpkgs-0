From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Wed, 29 Jul 2026 01:39:18 +0000
Message-ID: <531687.c5111747816@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-5111747816
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 531687`
Commit: [`17bc86250a3e7a1e93dccb60afc53a4fffd9127e`](https://github.com/NixOS/nixpkgs/commit/17bc86250a3e7a1e93dccb60afc53a4fffd9127e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17bc86250a3e7a1e93dccb60afc53a4fffd9127e..pull/531687/head))
Merge: [`0474561122df157e4410647505f812e19b7421a1`](https://github.com/NixOS/nixpkgs/commit/0474561122df157e4410647505f812e19b7421a1)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/30409264155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/rgia5ysv9ikzhj9x07kcxlsv6m9mp3xa-mozc-server-3.34.6239 \
  /nix/store/gpb9yqvssapfz1qcwmanxq4zcifdkj08-ibus-mozc-3.34.6239 \
  /nix/store/mfr9nwi6pvgcai5pxsd5p3ddmfaz2zjn-nixpkgs-manual-26.11 \
  /nix/store/lc3b1991mgdlx8rabwqqk1w6wp754sw3-fcitx5-mozc-3.34.6239 \
  /nix/store/b6gdiqc6hgdyrh4n1nhs3qxv24r1x8rr-ibus-mozc-3.34.6239 \
  /nix/store/9h1kbdmrdr32227l43s1q7wlpklmwv2n-emacs-mozc-3.34.6239 \
  /nix/store/yf83v3p4ii52rq7xgrkv1n953w31a5f8-fcitx5-mozc-3.34.6239 \
  /nix/store/3m4xkr32y2xa7zvx6sb48bzwcsxpfnmf-mozc-server-3.34.6239
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/74zsma0icbrbc6092vicz7jxha0n6idm-nixpkgs-manual-26.11 \
  /nix/store/pxbqrcd83k08jiyh6w7msnfdj2gy8d8f-ibus-mozc-3.34.6239 \
  /nix/store/j6ibna6csdan1rny54hx40gc5mnqk9rh-fcitx5-mozc-3.34.6239 \
  /nix/store/b9vawf21i4wscls69r61fl4x7al43svl-emacs-mozc-3.34.6239 \
  /nix/store/4i6ir39sjvaniw59c6paxnamx491np2n-mozc-server-3.34.6239 \
  /nix/store/jvnn7pfmmvr9jaaq3gx7vmbrlkmwdgnb-ibus-mozc-3.34.6239 \
  /nix/store/qck0cldvn4j379yqwl5y6hkmvjhfxksd-mozc-server-3.34.6239 \
  /nix/store/lh655qrvc63l1jmqc9xc042g4w920p9z-fcitx5-mozc-3.34.6239
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/shndk30cd9lzzn4qxjm0lh7g9mrlqwcb-nixpkgs-manual-26.11
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- emacs-mozc
- fcitx5-mozc
- fcitx5-mozc-ut
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- emacs-mozc
- fcitx5-mozc
- fcitx5-mozc-ut
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-manual
