From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yara-x: 1.18.0 -> 1.19.0
Date: Sun, 28 Jun 2026 12:08:14 +0000
Message-ID: <536258.c4826041870@nixpkgs.nixlore.dev>
In-Reply-To: <536258@nixpkgs.nixlore.dev>
References: <536258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536258#issuecomment-4826041870
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536258`
Commit: [`33882863bb7d5f722e946820d3ae8a28e9a5675c`](https://github.com/NixOS/nixpkgs/commit/33882863bb7d5f722e946820d3ae8a28e9a5675c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33882863bb7d5f722e946820d3ae8a28e9a5675c..pull/536258/head))
Merge: [`438062bb48ccc83dc12b26cae46ab0647aea4659`](https://github.com/NixOS/nixpkgs/commit/438062bb48ccc83dc12b26cae46ab0647aea4659)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28320515732/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f2ylwa77gsp4a9l1ycv6v18xzif9al0d-python3.14-yara-x-1.19.0 \
  /nix/store/8h2qvpa78mqs0h2ii703d7xc8yrmvy8v-python3.13-yara-x-1.19.0 \
  /nix/store/xi3qhx1zydph5vax9396bvy8p7zzk9ip-python3.13-yara-x-1.19.0-dist \
  /nix/store/7441ks63ww0bmjmzp72mzzzjnlbf64rs-python3.14-yara-x-1.19.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iz072whc95dibjnx3w1klidq9fp9985w-python3.13-yara-x-1.19.0-dist \
  /nix/store/gxs76f34f7jy2k8wjxyw95q4bvwjg9pr-python3.13-yara-x-1.19.0 \
  /nix/store/vfdapi67m915d2644ig56dl08zgl5a61-python3.14-yara-x-1.19.0 \
  /nix/store/i9x9757v8x75kfww9n2sh77g4r70k6aq-python3.14-yara-x-1.19.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a2h6bq9bi2a2xg1z5qj486dkqg17msi4-python3.14-yara-x-1.19.0 \
  /nix/store/nmvbjg1vxg666ilnc05mb3hikqim5hy4-python3.14-yara-x-1.19.0-dist \
  /nix/store/73jz5ri0gyvmvy4zbycx7bqiv2y2n10q-python3.13-yara-x-1.19.0-dist \
  /nix/store/vybv840yd26wmkh4rnnlvfyqip30nr3r-python3.13-yara-x-1.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pgmyl1csf9sbmb50ws1y64yv41igir49-python3.13-yara-x-1.19.0-dist \
  /nix/store/r1ngpv80awpajiq8gh4yzs020w4c31mp-python3.14-yara-x-1.19.0-dist \
  /nix/store/j21yiykk6nd45wjnrw2f8l645g8064l9-python3.13-yara-x-1.19.0 \
  /nix/store/j68hckplvg2hzkyn3wmagk092xx984r1-python3.14-yara-x-1.19.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.yara-x
- python314Packages.yara-x

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.yara-x
- python314Packages.yara-x

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.yara-x
- python314Packages.yara-x

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.yara-x
- python314Packages.yara-x
