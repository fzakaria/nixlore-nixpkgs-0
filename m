From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-synologydsm-api: 2.10.4 -> 2.11.1
Date: Sat, 07 Nov 2026 10:47:24 +0000
Message-ID: <573789.c6705810153@nixpkgs.nixlore.dev>
In-Reply-To: <573789@nixpkgs.nixlore.dev>
References: <573789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573789#issuecomment-6705810153
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 573789`
Commit: [`612dd6cda627a1dd740b6fcac8ba857dd55542eb`](https://github.com/NixOS/nixpkgs/commit/612dd6cda627a1dd740b6fcac8ba857dd55542eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/612dd6cda627a1dd740b6fcac8ba857dd55542eb..pull/573789/head))
Merge: [`7c40e54f09fd33f782d87061493e04492b4dc52b`](https://github.com/NixOS/nixpkgs/commit/7c40e54f09fd33f782d87061493e04492b4dc52b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42365134833/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1y5bid0cm7x6jxiwrmkjvbryzxk7b2f-homeassistant-test-synology_dsm-2026.10.4 \
  /nix/store/fqrrx9s4jq97yjl4kf0gwbcz00wxdgfi-python3.13-py-synologydsm-api-2.11.1 \
  /nix/store/88ggwi7n0m1ly2mily5gh4dpgaf4z5z9-python3.14-py-synologydsm-api-2.11.1-dist \
  /nix/store/3z52wwavbnhc4x489908xyahjchf3q2l-python3.14-py-synologydsm-api-2.11.1 \
  /nix/store/izsa8na5yj5bqbd45wjh4cww3nkjq11x-python3.13-py-synologydsm-api-2.11.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6sakdsh821p220hh1n2721ksiv1k2ndz-homeassistant-test-synology_dsm-2026.10.4 \
  /nix/store/b5zl90hi9svdb2f3xv95d8b0g4q893fy-python3.14-py-synologydsm-api-2.11.1-dist \
  /nix/store/lyq2lwz47annzw3m3k6nlnjnwb5612vi-python3.13-py-synologydsm-api-2.11.1 \
  /nix/store/r8bp82fwp06yfi1l9fyrxww01v5sb4bm-python3.13-py-synologydsm-api-2.11.1-dist \
  /nix/store/4r3id57ckvdh8w8mvcwm2wp5vi7qlvzc-python3.14-py-synologydsm-api-2.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahzc5fmp79a6rczpn70sifcdwnn0jl0n-python3.13-py-synologydsm-api-2.11.1-dist \
  /nix/store/j8vqq2z8bqwznisq56rcm3d2qg5mda3v-python3.14-py-synologydsm-api-2.11.1-dist \
  /nix/store/c7z89fakmb92dvld39zs0j0k5z39g2n6-python3.13-py-synologydsm-api-2.11.1 \
  /nix/store/ylpccz412a87iij21snb2wc2vz59y2v7-python3.14-py-synologydsm-api-2.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
- tests.home-assistant-components.synology_dsm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.py-synologydsm-api
- python313Packages.py-synologydsm-api
- tests.home-assistant-components.synology_dsm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
