From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Sat, 28 Nov 2026 07:26:21 +0000
Message-ID: <594460.c7235939759@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7235939759
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128072621.D9m9_cl5sJPWa_nncjXYBTzPSOovWz06JxvXT8ogb3c@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 594460`
Commit: [`46565696dd3035ccb54af487eee84f14769c485f`](https://github.com/NixOS/nixpkgs/commit/46565696dd3035ccb54af487eee84f14769c485f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46565696dd3035ccb54af487eee84f14769c485f..pull/594460/head))
Merge: [`9f779339a4fd066a4468b0eba00f4094860a0756`](https://github.com/NixOS/nixpkgs/commit/9f779339a4fd066a4468b0eba00f4094860a0756)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/46117491064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/ql6zba85pm8bbsskmsrgvw365grzlgwx-python3.13-sherpa-onnx-2.0.3 \
  /nix/store/4gnfsfan64bv50sd6m133bi05hqxs6pp-nixpkgs-manual-27.05 \
  /nix/store/5kjj53lgsnlr3nfspl605cf33dl72l4m-python3.14-sherpa-onnx-2.0.3 \
  /nix/store/5qwbd7sxyl1b9shncq00ppb0zc4lmqrk-sherpa-onnx-2.0.3-python \
  /nix/store/w6b3xf4s4lny4v9b3zakirr0m1k8cnzg-frigate-0.18.3 \
  /nix/store/519b57d35n9is185rybnd523hg1a2iyp-sherpa-onnx-2.0.3 \
  /nix/store/skvlw05zd3g4z4nl8f2nbq4yxvd7cw4v-sherpa-onnx-2.0.3-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/2pbp5k08hw1rcq0s0a8m5vs2gjihvpdw-sherpa-onnx-2.0.3-python \
  /nix/store/bz7gvh0qkq3vfg404j9hip07rmv21isl-sherpa-onnx-2.0.3 \
  /nix/store/zcqm96jpd64sxq655l71g2wd72iyqls6-python3.14-sherpa-onnx-2.0.3 \
  /nix/store/vgi5xfj5486q3cg52h5c5yzwgnzlkfv2-sherpa-onnx-2.0.3-debug \
  /nix/store/qv80gwhv181m51xd6zxjgmk3334vkmc7-python3.13-sherpa-onnx-2.0.3 \
  /nix/store/ciwvjvj0q5vrqyi07nba85qwx2f986vf-frigate-0.18.3 \
  /nix/store/1cw6rq1jck80qy8m41giwfqan3d2i3zw-nixpkgs-manual-27.05
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 5 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- sherpa-onnx
- python314Packages.sherpa-onnx
- frigate

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 5 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- sherpa-onnx
- python314Packages.sherpa-onnx
- frigate
