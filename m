From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 3.0.2 -> 3.1.0
Date: Tue, 11 Aug 2026 15:24:56 +0000
Message-ID: <551504.c5255192552@nixpkgs.nixlore.dev>
In-Reply-To: <551504@nixpkgs.nixlore.dev>
References: <551504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551504#issuecomment-5255192552
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551504`
Commit: [`237569823e2d32840cc6d040b466309e939889ba`](https://github.com/NixOS/nixpkgs/commit/237569823e2d32840cc6d040b466309e939889ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/237569823e2d32840cc6d040b466309e939889ba..pull/551504/head))
Merge: [`7daf557de16f269d4e7769f9b5d4237cd21e4344`](https://github.com/NixOS/nixpkgs/commit/7daf557de16f269d4e7769f9b5d4237cd21e4344)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31504724541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4w9wwdakmcpmgqzdgvb6ki38mlv33mv4-qmplay2-qt5-26.06.27 \
  /nix/store/2ffyslql0frafmrdwj7pnmfqs0mj7lr3-qmplay2-qt6-26.06.27 \
  /nix/store/yb314q003wfpr7w08nvglk0x8g3f80wh-qmmp-2.3.3 \
  /nix/store/1jcqwz0jl5dvqpvxlw9r2hb3vz6yykqd-libsidplayfp-3.1.0 \
  /nix/store/yirpq244j674q3ispc392pvj5jy2807l-audacious-plugins-4.5.1 \
  /nix/store/ayqsklnjz2wcvkxq32cir2if10ljgkx7-libsidplayfp-3.1.0-doc \
  /nix/store/06xkihlymrfb9hc3lgf705irxplgj9f6-libsidplayfp-3.1.0-dev \
  /nix/store/caddmjmx7apmm9rabz833sxk3zjgjpi6-sidplayfp-3.1.0 \
  /nix/store/gm7lmpnzwb88l56s03ns7k773ablsblx-audacious-4.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f21k294i56zjxh3bdhsfh0c242b27w0j-qmmp-2.3.3 \
  /nix/store/3vsdf510l7yr2vd5339mpplyzjfvvfwi-libsidplayfp-3.1.0 \
  /nix/store/r9jad7sjis4dxwxd75agrmf1nb6w4mrs-qmplay2-qt5-26.06.27 \
  /nix/store/15gbnwg3n8vlrmk4bgqq3v2fxgqs9iqi-sidplayfp-3.1.0 \
  /nix/store/f0hcvq58jcmym8nh616jwnqsdsr229r1-libsidplayfp-3.1.0-dev \
  /nix/store/l6q1bccwxc07qvn8iiqzy3kgn3g392y7-audacious-4.6.1 \
  /nix/store/s2l2rdd7ydj5v7cp3csw4lzirnpi8ybf-qmplay2-qt6-26.06.27 \
  /nix/store/c7s61m1zqbx1dqfm2csckivnwr1yfpys-libsidplayfp-3.1.0-doc \
  /nix/store/p4n9f5f34kzkpjy2h1pa53qdmgfh0i9c-audacious-plugins-4.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lgnjmfx8aa5845q338wrh2jb2fxk5bah-libsidplayfp-3.1.0 \
  /nix/store/pwd84mbvg58804ziaq7cg0qwfgc52m58-libsidplayfp-3.1.0-doc \
  /nix/store/zdv97rhaqw2mh65dvaban32gj2dgxh1v-libsidplayfp-3.1.0-dev \
  /nix/store/xmda90fjh2gmxr8b8l6iwnxf8pj6cajq-sidplayfp-3.1.0
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- audacious
- audacious-plugins
- libsidplayfp
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- sidplayfp

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- audacious
- audacious-plugins
- libsidplayfp
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- sidplayfp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- libsidplayfp
- sidplayfp
