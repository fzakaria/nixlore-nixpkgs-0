From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulsar: 4.1.0 -> 4.2.0
Date: Sun, 14 Jun 2026 14:29:21 +0000
Message-ID: <531664.c4702042350@nixpkgs.nixlore.dev>
In-Reply-To: <531664@nixpkgs.nixlore.dev>
References: <531664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531664#issuecomment-4702042350
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531664`
Commit: [`06efad4c986232f8753df39f88b3ac7243a70239`](https://github.com/NixOS/nixpkgs/commit/06efad4c986232f8753df39f88b3ac7243a70239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06efad4c986232f8753df39f88b3ac7243a70239..pull/531664/head))
Merge: [`34e456c7d47bead094d969110257558c3e34d999`](https://github.com/NixOS/nixpkgs/commit/34e456c7d47bead094d969110257558c3e34d999)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27501602972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bfikl6qhdh7z605i49l9szjrzrl3dri9-python3.14-pulsar-client-3.10.0-dist \
  /nix/store/jc5xwbl6d4kbn8jdhx6v95xa0h8hpc5c-libpulsar-4.2.0 \
  /nix/store/ajgc9nf4izh8av2ckzri21jmzipzqw5n-python3.14-pulsar-client-3.10.0 \
  /nix/store/pg19nsz65cjl4yphazhqhk2wa7m0zyd3-python3.13-pulsar-client-3.10.0-dist \
  /nix/store/fa5sbi7aiqkii9qms6nl8hwyrj1rni6n-python3.13-pulsar-client-3.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/by9z6d7ibz9wa9xss98b911wrg6gl1vj-libpulsar-4.2.0 \
  /nix/store/cjn5y34wgd4v1a4gmqnghpiq5yhvjyvx-python3.14-pulsar-client-3.10.0-dist \
  /nix/store/danzygv9kdvi6h86jjd77i5sc6j2s19k-python3.13-pulsar-client-3.10.0 \
  /nix/store/kd1zxz5bvj7njq1h2qvmn8npzp0f3ba6-python3.14-pulsar-client-3.10.0 \
  /nix/store/ipwwdh7fqk2kg62pslpilb8hfj3f3ynl-python3.13-pulsar-client-3.10.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/indrra7mvpmiibw67h6bl8f1rmpkly4a-python3.13-pulsar-client-3.10.0-dist \
  /nix/store/jz5xc05mv7ar28gznik70cj0kgqnzy75-python3.14-pulsar-client-3.10.0 \
  /nix/store/l0aj6sfdqh2rl823h2ln5dnny5d2algz-libpulsar-4.2.0 \
  /nix/store/83vj7xkrnb6rylbsg7xh84qly3wzdshc-python3.14-pulsar-client-3.10.0-dist \
  /nix/store/2qr74w8g8cp0naz8lmzcy5yqcfcn2w6y-python3.13-pulsar-client-3.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c37xs12nbk1fqirsszyyp1ps5rgr2w4c-python3.13-pulsar-client-3.10.0-dist \
  /nix/store/1drvbwd3y9734gq4h95wy7sdzpgsj9bd-libpulsar-4.2.0 \
  /nix/store/1yg1lddgvndvs52pvgvhwiaz9084f1r1-python3.14-pulsar-client-3.10.0-dist \
  /nix/store/l10awp1xyssncm5liz4515cfqm0s5wz9-python3.13-pulsar-client-3.10.0 \
  /nix/store/d1j5cdngqnpp1638rgqwccfmcgdw44j4-python3.14-pulsar-client-3.10.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- libpulsar
- python313Packages.pulsar-client
- python314Packages.pulsar-client

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- libpulsar
- python313Packages.pulsar-client
- python314Packages.pulsar-client

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- libpulsar
- python313Packages.pulsar-client
- python314Packages.pulsar-client

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- libpulsar
- python313Packages.pulsar-client
- python314Packages.pulsar-client
