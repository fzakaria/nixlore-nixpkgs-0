From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_remove_withVendoredCACert;_2.3.0-rolling-2?= =?utf-8?q?026-11-05_=E2=86=92_2.3.0-rolling-2026-11-06?=
Date: Fri, 06 Nov 2026 16:23:01 +0000
Message-ID: <583917.c6689732934@nixpkgs.nixlore.dev>
In-Reply-To: <583917@nixpkgs.nixlore.dev>
References: <583917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583917#issuecomment-6689732934
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583917`
Commit: [`07bd64de5476371b71cb420ac8095f099ac7f062`](https://github.com/NixOS/nixpkgs/commit/07bd64de5476371b71cb420ac8095f099ac7f062) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07bd64de5476371b71cb420ac8095f099ac7f062..pull/583917/head))
Merge: [`fad5d781a62f565e6c3ddd67869367a218d8aa4f`](https://github.com/NixOS/nixpkgs/commit/fad5d781a62f565e6c3ddd67869367a218d8aa4f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42249640718/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/pr5yjaq22hzy2cv8i58qdi99gnhyp4ha-h2o-2.3.0-rolling-2026-11-06-man \
  /nix/store/xzna4xrd87mbr5b838zvjz3cwfi123d8-h2o-2.3.0-rolling-2026-11-06 \
  /nix/store/sdzrzbid4nhx8k2k07bdav9997ijgkla-h2o-2.3.0-rolling-2026-11-06-lib \
  /nix/store/bh17773aqx797jnn82zqgf574774rzqk-h2o-2.3.0-rolling-2026-11-06-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/bhwdxwda34bwfd3xx1g1jdcwdbmvfk2r-h2o-2.3.0-rolling-2026-11-06-dev \
  /nix/store/h9mknbbqpm9fxk3ji3fi62pj2wfzw6w5-h2o-2.3.0-rolling-2026-11-06 \
  /nix/store/7gkwiw6zlqqaf14sgdw8xpgrvnx2csmr-h2o-2.3.0-rolling-2026-11-06-man \
  /nix/store/9q2bq7ag6k3m9jl3qx4lc0vwd2mvswhq-h2o-2.3.0-rolling-2026-11-06-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o
