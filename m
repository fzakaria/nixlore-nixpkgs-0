From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-bsblan: 6.1.9 -> 6.1.11
Date: Fri, 23 Oct 2026 22:27:16 +0000
Message-ID: <577014.c6375977383@nixpkgs.nixlore.dev>
In-Reply-To: <577014@nixpkgs.nixlore.dev>
References: <577014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577014#issuecomment-6375977383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577014`
Commit: [`3e4f006fb9936dcd782d62f017482e52dcf50bc8`](https://github.com/NixOS/nixpkgs/commit/3e4f006fb9936dcd782d62f017482e52dcf50bc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e4f006fb9936dcd782d62f017482e52dcf50bc8..pull/577014/head))
Merge: [`6b48c6d118dd2a61b911278f8e909538667fad9c`](https://github.com/NixOS/nixpkgs/commit/6b48c6d118dd2a61b911278f8e909538667fad9c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033058149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzd0432mrakrdv8jipgmfpza47hlr428-python3.14-python-bsblan-6.1.11-dist \
  /nix/store/2gf97n37xl01krz54vd9nw8xg6yfm3s5-python3.14-python-bsblan-6.1.11 \
  /nix/store/agw3g8xjd62m5k0b269skfs5gysbh0h7-python3.13-python-bsblan-6.1.11-dist \
  /nix/store/nx4y8sja4dnjadp982hshprvbxdpcy3b-python3.13-python-bsblan-6.1.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4pyg8vv6k1v5lpzl4pdvpmg77ff5ijz-python3.13-python-bsblan-6.1.11 \
  /nix/store/z2zhgjlsqkhy4x2cfklk8nib35z17i2s-python3.14-python-bsblan-6.1.11-dist \
  /nix/store/wffynym8hpgb2z08kkn4sv15wb871cdy-python3.13-python-bsblan-6.1.11-dist \
  /nix/store/8hz8rird3ndc0ca41kdp3c543482wb8n-python3.14-python-bsblan-6.1.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aia4c0lh39bqdn1v02m6dbr191pblm0d-python3.13-python-bsblan-6.1.11-dist \
  /nix/store/pxmvbiv7i3mnsms3xym1skphbjavdz4p-python3.14-python-bsblan-6.1.11-dist \
  /nix/store/f4cj79wx6h20nd2wh52mzg8c07g0k9h3-python3.13-python-bsblan-6.1.11 \
  /nix/store/xlw10jl6a6l2bjmmlbd1g04a2flpf6wq-python3.14-python-bsblan-6.1.11
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.bsblan

  :white_check_mark: 2 packages built:

- python314Packages.python-bsblan
- python313Packages.python-bsblan

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.bsblan

  :white_check_mark: 2 packages built:

- python313Packages.python-bsblan
- python314Packages.python-bsblan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-bsblan
- python314Packages.python-bsblan
