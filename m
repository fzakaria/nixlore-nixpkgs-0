From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyenphase: 2.4.9 -> 3.0.0
Date: Sat, 27 Jun 2026 03:25:07 +0000
Message-ID: <535890.c4815026325@nixpkgs.nixlore.dev>
In-Reply-To: <535890@nixpkgs.nixlore.dev>
References: <535890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535890#issuecomment-4815026325
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535890`
Commit: [`0d9aaf29d17e369c2f31420ddd1c69d42811fa20`](https://github.com/NixOS/nixpkgs/commit/0d9aaf29d17e369c2f31420ddd1c69d42811fa20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d9aaf29d17e369c2f31420ddd1c69d42811fa20..pull/535890/head))
Merge: [`3c08ba52a9d7e2ec8b6b49bf679b73e11d366eba`](https://github.com/NixOS/nixpkgs/commit/3c08ba52a9d7e2ec8b6b49bf679b73e11d366eba)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28276915943/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rc0mkbcjc9lcx9ijdbn5kbp2xc415jyj-homeassistant-test-enphase_envoy-2026.6.4 \
  /nix/store/zfnbnb8grrd7xy9y1pw2q9kpg8jawg6g-python3.13-pyenphase-3.0.0 \
  /nix/store/1ijb2ddamfd9kj62qdfc3j6pw7h8nb7l-python3.13-pyenphase-3.0.0-dist \
  /nix/store/xhw80p0307v0m5r3jjr1gflx8fqqiswa-python3.14-pyenphase-3.0.0 \
  /nix/store/88xkf6fhhx1lrapf32dy3ll41kz8pz8d-python3.14-pyenphase-3.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9llj7k1igmqg7ssrvrjp5kn1nsllkgzf-python3.13-pyenphase-3.0.0 \
  /nix/store/n7giippixvvrbky6dq7rhayzrsl6zn89-homeassistant-test-enphase_envoy-2026.6.4 \
  /nix/store/xwddryiabd5cby32w7gjdv89bjxa7q7z-python3.14-pyenphase-3.0.0 \
  /nix/store/dr6m3dyfpa6b65y94kksl3qq9v0dcwa9-python3.14-pyenphase-3.0.0-dist \
  /nix/store/svwbmlpwqhi4mk8n28kagbjxfksy52sl-python3.13-pyenphase-3.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0y2djinhbacnyz73ylh3a0n2vnbxam1n-python3.13-pyenphase-3.0.0 \
  /nix/store/ygn5ddy69r91mcyxy376ddc10y1apsk7-python3.13-pyenphase-3.0.0-dist \
  /nix/store/ac8ld5zi7xhqq1y8mjgpm4wdaychkav1-python3.14-pyenphase-3.0.0-dist \
  /nix/store/hddx3ph2fy9hg4lhwbpisw1a919kgwrn-python3.14-pyenphase-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7h5gazralq1q6qd8pxb72n2ibw0vqja0-python3.13-pyenphase-3.0.0-dist \
  /nix/store/fi6sn91i9ihs9xdq09cr6mgh2v5vsdds-python3.14-pyenphase-3.0.0-dist \
  /nix/store/rp38schm4x25kn8azrqfmm0ddfildjs5-python3.14-pyenphase-3.0.0 \
  /nix/store/7wl9szwn60whvkqwvgrzsvfy24pwdbqw-python3.13-pyenphase-3.0.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.pyenphase
- python314Packages.pyenphase
- tests.home-assistant-components.enphase_envoy

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.pyenphase
- python314Packages.pyenphase
- tests.home-assistant-components.enphase_envoy

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyenphase
- python314Packages.pyenphase

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyenphase
- python314Packages.pyenphase
