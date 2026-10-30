From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyside6-qtads: 5.0.0 -> 5.1.1.1
Date: Fri, 30 Oct 2026 21:16:51 +0000
Message-ID: <550020.c6533639526@nixpkgs.nixlore.dev>
In-Reply-To: <550020@nixpkgs.nixlore.dev>
References: <550020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550020#issuecomment-6533639526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 550020`
Commit: [`925d92e4a39249c27b67a2df944446ef3a56a64c`](https://github.com/NixOS/nixpkgs/commit/925d92e4a39249c27b67a2df944446ef3a56a64c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/925d92e4a39249c27b67a2df944446ef3a56a64c..pull/550020/head))
Merge: [`7cc6362e1c9eb5db93672d3e64ac42426943fc4c`](https://github.com/NixOS/nixpkgs/commit/7cc6362e1c9eb5db93672d3e64ac42426943fc4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41128875923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jyrwn113i1xz27kkwm3ifr2jhvd22rki-python3.13-pyside6-qtads-5.1.1.1-dist \
  /nix/store/0djjdl2id24q1k0jh2kiwlsjs1ckrcan-angr-management-10.0.4 \
  /nix/store/jbcglsj4gw1gydd7wash18503asz6x9v-angr-management-10.0.4-dist \
  /nix/store/rw1636k46mln0lzc2gj21xn0ndxvmg2y-python3.14-pyside6-qtads-5.1.1.1-dist \
  /nix/store/0dic1iisnsk37366pmp1gjs8011np620-python3.14-pyside6-qtads-5.1.1.1 \
  /nix/store/15mgr86sxkbl29vk9q2515y45x9nbnly-python3.13-pyside6-qtads-5.1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0nyksajx5ij6nvy8waqrkvd4d206822-angr-management-10.0.4-dist \
  /nix/store/lcipdmk6lhrv8pzhqa453d835lm6vfwb-python3.14-pyside6-qtads-5.1.1.1-dist \
  /nix/store/yh2zw1vg9qw6ssp4a9c24rbjq321n267-angr-management-10.0.4 \
  /nix/store/hdcnx0mnkgivf1rs6p3553fqpj8kswjn-python3.13-pyside6-qtads-5.1.1.1-dist \
  /nix/store/d6qdw9avswxvcldff5s2qd786id9cj85-python3.13-pyside6-qtads-5.1.1.1 \
  /nix/store/88cahjix11wsaiyy1vdq65li3s88gk8g-python3.14-pyside6-qtads-5.1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g6w4xaij5aixndghvz5ris2gy1cbh2xc-python3.13-pyside6-qtads-5.1.1.1 \
  /nix/store/j88lzlky9xkdhsrpa5fn9kds5ms9bi75-python3.14-pyside6-qtads-5.1.1.1 \
  /nix/store/8admf7f7xq9a2v1sy4klkkmb2hla3f7w-python3.13-pyside6-qtads-5.1.1.1-dist \
  /nix/store/fklz563fjdj9nhrln8phmn4nvsa4bs45-python3.14-pyside6-qtads-5.1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyside6-qtads
- angr-management
- python313Packages.pyside6-qtads

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyside6-qtads
- python313Packages.pyside6-qtads
- angr-management

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyside6-qtads
- python314Packages.pyside6-qtads
