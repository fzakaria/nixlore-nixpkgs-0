From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: 2.4.1 -> 2.5.0
Date: Sun, 14 Jun 2026 06:34:45 +0000
Message-ID: <531522.c4700935602@nixpkgs.nixlore.dev>
In-Reply-To: <531522@nixpkgs.nixlore.dev>
References: <531522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531522#issuecomment-4700935602
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531522`
Commit: [`cbdfc4a89886cf8afc98eb787fc7915aa7cf3a8e`](https://github.com/NixOS/nixpkgs/commit/cbdfc4a89886cf8afc98eb787fc7915aa7cf3a8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbdfc4a89886cf8afc98eb787fc7915aa7cf3a8e..pull/531522/head))
Merge: [`f43d1b6067df275360efadf7a70cdfde2a4924f7`](https://github.com/NixOS/nixpkgs/commit/f43d1b6067df275360efadf7a70cdfde2a4924f7)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27488173736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7j8dh1y51fyv31a1cdgccxmggirj2nmk-librelane-3.0.4 \
  /nix/store/jgvjq6wpi8bgb1jjifkr0qira2i191d1-librelane-3.0.4-dist \
  /nix/store/nf0r85sg9pllxh9mn76r42b057nv64aa-ciel-2.5.0 \
  /nix/store/ylywbdmql9sjy5igdbkg78p8xyj8xhw5-ciel-2.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/56fw6g3i5myb4nfqk6nz2snlz9d65h9s-librelane-3.0.4 \
  /nix/store/cipvsxjnhbsyavx6w118v28xv7bmziwy-ciel-2.5.0-dist \
  /nix/store/k1zwi6sgyarmd8iiz8pn0bfmb12g5sg7-librelane-3.0.4-dist \
  /nix/store/vdhkh0db8acj8w04mlbsl024i21cajbd-ciel-2.5.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/00clp810j29mq0h5acnksiirh0k49h5a-ciel-2.5.0-dist \
  /nix/store/l516g9nm0205wrb4fgpv58kgfrwn8wf0-ciel-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rpykkn9m3db5i95sk1d0rahqq59kqvg4-ciel-2.5.0 \
  /nix/store/hma9a310wy3mwfbifbpsdiwwycfpgrki-ciel-2.5.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- librelane
- pdk-ciel

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- librelane
- pdk-ciel

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- pdk-ciel

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- pdk-ciel
