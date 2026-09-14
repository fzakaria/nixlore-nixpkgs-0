From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.6.5 -> 7.6.6
Date: Mon, 14 Sep 2026 15:27:11 +0000
Message-ID: <562216.c5666401528@nixpkgs.nixlore.dev>
In-Reply-To: <562216@nixpkgs.nixlore.dev>
References: <562216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562216#issuecomment-5666401528
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562216`
Commit: [`c31fbcec1a0de58c608ee0487fd56bd3a236a199`](https://github.com/NixOS/nixpkgs/commit/c31fbcec1a0de58c608ee0487fd56bd3a236a199) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c31fbcec1a0de58c608ee0487fd56bd3a236a199..pull/562216/head))
Merge: [`8f933fc8cf7fdde4231140b5cefd99e6257e7974`](https://github.com/NixOS/nixpkgs/commit/8f933fc8cf7fdde4231140b5cefd99e6257e7974)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34852479803/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/kf93hq6r6c2dm64wijbas2mh0s7jvswb-knowsmore-0.1.51-dist \
  /nix/store/380cgdbawnn8p4198l4npddnvcwpqi1s-python3.14-psrpcore-0.3.1-dist \
  /nix/store/b1wbdf0laan994q8s9vvm1g7krqv4myb-netexec-1.5.1 \
  /nix/store/mhsvws18y8msqs9ck92jk7pgjmmphsl6-netexec-1.5.1-dist \
  /nix/store/wfc3a6ipdkh31hf442vs0p61k4szi906-python3.13-psrpcore-0.3.1-dist \
  /nix/store/n0ssys2vryv565prp08l87b7aymg2sld-adscan-12.0.0-dist \
  /nix/store/9wnk9q1gsi0kpmfjcckpw4849bq2hj4h-python3.13-pypsrp-0.9.1 \
  /nix/store/pkahpzlfdf5rh6jkqwfhwwz2576r4pjr-python3.13-pypsrp-0.9.1-dist \
  /nix/store/lv6k10m04pa3win9j4xqd5fg874aql3n-evil-winrm-py-1.6.0-dist \
  /nix/store/9wp7bwj0q55pfvqlbmqk4aic9sjinfwg-knowsmore-0.1.51 \
  /nix/store/0l8ijlph8219h55w9as4iln23mkrn8gk-adscan-12.0.0 \
  /nix/store/q6agnqcni9al9hmakrxknl88p4b4x0nx-python3.14-pypsrp-0.9.1-dist \
  /nix/store/djvrs9p7f74clxccgxfx99rfyll93whm-ilspycmd-9.1 \
  /nix/store/br56dq8yn1ph57w9p9q6llv6n5l11nv5-python3.13-psrpcore-0.3.1 \
  /nix/store/f1whmz4z3v3h7d9zdrls9ibln85c2vc4-python3.14-psrpcore-0.3.1 \
  /nix/store/ms361c6snyn9pxplsd4q12qbl5r6jwnv-powershell-7.6.6 \
  /nix/store/n0gy9c4adbw03800sk0av7ja2c287s8q-powershell-editor-services-4.7.0 \
  /nix/store/pg30mik1i547lsld0rbmn4xyawlk319c-atomic-operator-0.8.5-dist \
  /nix/store/cfbwsyah30dj06lanqfkljx4bl25s9pw-python3.14-pypsrp-0.9.1 \
  /nix/store/hl7pk4zskz5wslncxjpr12mdlrgn1gqi-windmill-1.601.1 \
  /nix/store/xsk0x4x802gamkqxj32q9rix93kvplnh-atomic-operator-0.8.5 \
  /nix/store/xp2f0haicqpwzjj3by9va12sh535rjrq-evil-winrm-py-1.6.0
```
---
### `x86_64-linux`
:white_check_mark: 13 packages built:

- adscan
- atomic-operator
- evil-winrm-py
- ilspycmd
- knowsmore
- netexec
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- windmill
