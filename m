From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Tue, 24 Nov 2026 19:06:27 +0000
Message-ID: <576696.c7141608543@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-7141608543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 576696`
Commit: [`227466fc6331ab27f66d70b744219b0c4a8b9647`](https://github.com/NixOS/nixpkgs/commit/227466fc6331ab27f66d70b744219b0c4a8b9647) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/227466fc6331ab27f66d70b744219b0c4a8b9647..pull/576696/head))
Merge: [`81ee7698435b9a97f4a3cd55dd819b6119ddea41`](https://github.com/NixOS/nixpkgs/commit/81ee7698435b9a97f4a3cd55dd819b6119ddea41)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/45425638033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/lrp888z7q2azx42azmmgb9rlcp3d11qz-fcitx5-mozc-3.35.6354 \
  /nix/store/xrax4bvyn4cpdc8z38lf4r9vbiqwnla1-bazel-9.3.3 \
  /nix/store/m692dx14hqz3nzv6hlny0kpqdjnnmdmi-veridian-0-unstable-2025-11-30 \
  /nix/store/q6f4bgkl97sygch22j6ma0xg4443n1mj-ibus-mozc-3.35.6354 \
  /nix/store/smic5wxhnf06lvw8nnhdf8z7j7kj6104-fcitx5-mozc-3.35.6354 \
  /nix/store/iqvbnm7a1ww51y37c8a4mbf5m8lgysmr-verible-0.0.4298 \
  /nix/store/hshvpaqjgcdggbf9xlngkkldj0jm4if6-ibus-mozc-3.35.6354 \
  /nix/store/3np6cgl6js3ylpyr73l716myg7ws2rnp-mozc-server-3.35.6354 \
  /nix/store/z9klb9f8pwkldzvvkpd4pvwh5yzqgikd-emacs-mozc-3.35.6354 \
  /nix/store/srlf8pmrr9km39nyjq84va1prb1q890p-perf_data_converter-0-unstable-2026-09-02 \
  /nix/store/piiawfgz4bmmnvmlq8lq1wydin2pwjf3-mozc-server-3.35.6354
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/pqz5mkqvyi1i8cyppdhzvxarmfddma4x-verible-0.0.4298 \
  /nix/store/3xr1ngf3b9pa5ybfqm942y9nczr9wxjq-mozc-server-3.35.6354 \
  /nix/store/x7p5f3df7a2l5ar6glnh3vm45l8ddvfd-perf_data_converter-0-unstable-2026-09-02 \
  /nix/store/iqphyarf5flibyqm9lyhmxjbavxz1ihp-ibus-mozc-3.35.6354 \
  /nix/store/pkr9dml25mlx0d6wmy5m2bij58qxnxww-bazel-9.3.3 \
  /nix/store/yrc2skxxx27wln3gpd3jp3gq6ig33wn8-fcitx5-mozc-3.35.6354 \
  /nix/store/fv5iygjibsm5bzjsz6m4mx2qm8mkfg20-emacs-mozc-3.35.6354 \
  /nix/store/biil2kbals5fhzmk0ydjb7fwgbn9xi46-mozc-server-3.35.6354 \
  /nix/store/b58mpqrxa62g67xq9f0izscg09hz5q3w-veridian-0-unstable-2025-11-30 \
  /nix/store/6z98ghrfx0y60n2n20scv4smz210p5m5-fcitx5-mozc-3.35.6354 \
  /nix/store/bjicrvq6pkx1gx04h5x2l9ai9gw5wvmf-ibus-mozc-3.35.6354
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/vvlqp5cw6nadss4zr920s43ldvazfwy1-bazel-9.3.3
```
---
### `x86_64-linux`
:white_check_mark: 11 packages built:

- bazel_9
- emacs-mozc
- ibus-mozc (ibus-engines.mozc)
- fcitx5-mozc-ut
- mozc
- mozc-ut
- perf_data_converter
- verible
- fcitx5-mozc
- ibus-engines.mozc-ut
- veridian

---
### `aarch64-linux`
:white_check_mark: 11 packages built:

- bazel_9
- fcitx5-mozc
- ibus-mozc (ibus-engines.mozc)
- emacs-mozc
- mozc
- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut
- perf_data_converter
- verible
- veridian

---
### `aarch64-darwin` (sandbox = true)
:x: 1 package failed to build:

- verible
:white_check_mark: 1 package built:

- bazel_9
