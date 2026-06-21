From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plugwise: 1.11.4 -> 1.12.0
Date: Sun, 21 Jun 2026 06:05:23 +0000
Message-ID: <533806.c4761085075@nixpkgs.nixlore.dev>
In-Reply-To: <533806@nixpkgs.nixlore.dev>
References: <533806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533806#issuecomment-4761085075
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533806`
Commit: [`257e5bc2338d68e18b7915ae2282114fbb0c5c78`](https://github.com/NixOS/nixpkgs/commit/257e5bc2338d68e18b7915ae2282114fbb0c5c78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/257e5bc2338d68e18b7915ae2282114fbb0c5c78..pull/533806/head))
Merge: [`55bfe9050ef8952fcd8917e720bc9b82f847ece2`](https://github.com/NixOS/nixpkgs/commit/55bfe9050ef8952fcd8917e720bc9b82f847ece2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895345695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/611skd7zfld581nayiz08xmbz49q573a-python3.13-plugwise-1.12.0-dist \
  /nix/store/48mlsvia6zy8nii19b4diqqx3qs8n664-python3.13-plugwise-1.12.0 \
  /nix/store/ldp4x1arylr1p85bcpkmb36xxjflfxiw-python3.14-plugwise-1.12.0-dist \
  /nix/store/k0rdanrwkd84cnc13qgc874sk5fz4939-homeassistant-test-plugwise-2026.6.4 \
  /nix/store/1h2kjrnchwckyz5h7chwlyciwrrsws45-python3.14-plugwise-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pn33ljkvnz8mnjddri2gad7xll3jb3ra-python3.14-plugwise-1.12.0 \
  /nix/store/sprxssxn23qvbzg4k0ksf8qai5myaiba-python3.13-plugwise-1.12.0 \
  /nix/store/j88d5p37zb6qcmjhjr77ak2ik2fa81wa-homeassistant-test-plugwise-2026.6.4 \
  /nix/store/s8zgps4j5xl70mvw8ybjlpdq9n9c7a8l-python3.13-plugwise-1.12.0-dist \
  /nix/store/2kkrp8sdgvd52habsmbv200z8ba0wqj7-python3.14-plugwise-1.12.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/p4kypzb871nzgbfnlwh8wqx8n2aml3pz-python3.14-plugwise-1.12.0-dist \
  /nix/store/s2zfw69b0g2ncbjcn5cy3f3zayql4b33-python3.14-plugwise-1.12.0 \
  /nix/store/6fml49n2jr5j7s3kik0j3sq1lf3wgm11-python3.13-plugwise-1.12.0 \
  /nix/store/n4nahl70wn5nyw9dy12fkwnw5flpb8cb-python3.13-plugwise-1.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/78ggrmqv619728d85hjrwj4xszx480jz-python3.13-plugwise-1.12.0 \
  /nix/store/qm1alr3xz968h4wysy2z90iswhc55zv9-python3.13-plugwise-1.12.0-dist \
  /nix/store/d8h3b92qm1p92addjnqjgxkbr55cgjxz-python3.14-plugwise-1.12.0-dist \
  /nix/store/199qjm09gg0vph9c69jmc2i9jf51pvgw-python3.14-plugwise-1.12.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.plugwise
- python314Packages.plugwise
- tests.home-assistant-components.plugwise

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.plugwise
- python314Packages.plugwise
- tests.home-assistant-components.plugwise

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.plugwise
- python314Packages.plugwise

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.plugwise
- python314Packages.plugwise
