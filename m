From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.data-grand-lyon-ha: 0.8.0 -> 0.9.0
Date: Sat, 27 Jun 2026 14:44:40 +0000
Message-ID: <536040.c4818497053@nixpkgs.nixlore.dev>
In-Reply-To: <536040@nixpkgs.nixlore.dev>
References: <536040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536040#issuecomment-4818497053
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536040`
Commit: [`696778700a7aaf3a16a5829701d637dde4820ab4`](https://github.com/NixOS/nixpkgs/commit/696778700a7aaf3a16a5829701d637dde4820ab4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/696778700a7aaf3a16a5829701d637dde4820ab4..pull/536040/head))
Merge: [`52592054f4192ff675fb3954a9f150469c6719fd`](https://github.com/NixOS/nixpkgs/commit/52592054f4192ff675fb3954a9f150469c6719fd)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28292265098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3838r73438n42416n5d4rc4k43xicjwh-python3.14-data-grand-lyon-ha-0.9.0-dist \
  /nix/store/2kq25dqx3l5ybx91jmr7qw5fcf5ps5nb-python3.13-data-grand-lyon-ha-0.9.0-dist \
  /nix/store/d40dqxd038h3cpnw32nl7xq0qbyis02f-python3.13-data-grand-lyon-ha-0.9.0 \
  /nix/store/42ng8r21d750d7y8bn9iyl8c2f3ggsq3-homeassistant-test-data_grand_lyon-2026.6.4 \
  /nix/store/fb6m2wx8zm6mjdj1qsbg3vdqqwz9x8br-python3.14-data-grand-lyon-ha-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hcg1mv4971zz9vxwng39l330v1dlajrn-python3.13-data-grand-lyon-ha-0.9.0-dist \
  /nix/store/ah4dzg3c7qw5llkf54q2wbg05jzim7qk-python3.13-data-grand-lyon-ha-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mwia0r2yvqf7y70zvfxagvcnv6bynz99-python3.13-data-grand-lyon-ha-0.9.0-dist \
  /nix/store/5i204b2wpk83m00qqima7gkl2124lag1-python3.14-data-grand-lyon-ha-0.9.0 \
  /nix/store/swcckw164yhnd9gj64yg0xp2czjrj962-python3.13-data-grand-lyon-ha-0.9.0 \
  /nix/store/pzspnlrmlh59zfh641wmhbx137xmpdd0-python3.14-data-grand-lyon-ha-0.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3gk1qcascf2pw3jdaddqm4sd07lbwki0-python3.14-data-grand-lyon-ha-0.9.0-dist \
  /nix/store/rqyjsqygzjkrgxm7zl63nwvmlzpg5ija-python3.13-data-grand-lyon-ha-0.9.0 \
  /nix/store/9av1v4aln0wypmd82kf021zy831v9j54-python3.14-data-grand-lyon-ha-0.9.0 \
  /nix/store/4bldc93bafwkg9xr9sqdpfbimh9v8lsf-python3.13-data-grand-lyon-ha-0.9.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.data-grand-lyon-ha
- python314Packages.data-grand-lyon-ha
- tests.home-assistant-components.data_grand_lyon

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python314Packages.data-grand-lyon-ha
- tests.home-assistant-components.data_grand_lyon
:white_check_mark: 1 package built:

- python313Packages.data-grand-lyon-ha

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.data-grand-lyon-ha
- python314Packages.data-grand-lyon-ha

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.data-grand-lyon-ha
- python314Packages.data-grand-lyon-ha
