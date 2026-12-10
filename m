From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Thu, 10 Dec 2026 11:16:58 +0000
Message-ID: <594460.c7584178743@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7584178743
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594460`
Commit: [`e0ce9285c1c1414e59338522c40823904e455bf0`](https://github.com/NixOS/nixpkgs/commit/e0ce9285c1c1414e59338522c40823904e455bf0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0ce9285c1c1414e59338522c40823904e455bf0..pull/594460/head))
Merge: [`98fa7774f9a5ab188fe9019deabba8d62ac80fd0`](https://github.com/NixOS/nixpkgs/commit/98fa7774f9a5ab188fe9019deabba8d62ac80fd0)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/48500288422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/i4sa0a3axwhv725zhlx46xkczx41nm5q-python3.13-sherpa-onnx-2.0.4 \
  /nix/store/kbg4fh6xgpzkg6bbkxa2kaigc52xf59c-nixpkgs-manual-27.05 \
  /nix/store/c0ydxxcjbz0kcbykpjnjk10nkgciphc5-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/9shp5py5h5zyl6cgsr96f4v992rxh2sd-sherpa-onnx-2.0.4-python \
  /nix/store/ip7zy8g9fj7kkaybr88anw6kd2hdp0sb-frigate-0.18.3 \
  /nix/store/dacis0bj226y64c1nfx7f6avhmymq47c-sherpa-onnx-2.0.4 \
  /nix/store/syjlq4km639f7a9hy4d9vpvvf8zh2c9m-sherpa-onnx-2.0.4-debug \
  /nix/store/brb2py8wmmjakjbac5z47i84037ai2vg-fcitx5-vinput-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/j6yz5zslqq2cxvkb935nli0a9xhc50zk-nixpkgs-manual-27.05 \
  /nix/store/1yw8kdc7yyln2a2wj12iacgc2k8qcybm-sherpa-onnx-2.0.4-debug \
  /nix/store/paw01nlbk0fbqcgwk8wmrs41f2kqq0zd-sherpa-onnx-2.0.4-python \
  /nix/store/iykmcaxpzxrv71rrilkm6kn72qlq3jng-frigate-0.18.3 \
  /nix/store/q0vjgzlp05y4xxq536vdlb3j7xv11754-sherpa-onnx-2.0.4 \
  /nix/store/kia57g28i0dckfp2x9fpdlsvm6akg20i-fcitx5-vinput-2.5.0 \
  /nix/store/1kcr61qf6lx3grrd1vz9fly9cdvnr4a6-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/z33crhvsx33pfzhpcywdirryxhy1g1yv-python3.13-sherpa-onnx-2.0.4
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- fcitx5-vinput
- python314Packages.sherpa-onnx
- sherpa-onnx
- python313Packages.sherpa-onnx
- frigate

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
- fcitx5-vinput
- frigate
