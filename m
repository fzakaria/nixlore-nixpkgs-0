From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Wed, 09 Dec 2026 14:36:41 +0000
Message-ID: <594460.c7554512971@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7554512971
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209143641.dNedJrBeLYEwoZBToAX6ktfMpQH3Lr9jbVR20nwvunc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594460`
Commit: [`c220fc519fd74c1555f3389a84cc776449f950c8`](https://github.com/NixOS/nixpkgs/commit/c220fc519fd74c1555f3389a84cc776449f950c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c220fc519fd74c1555f3389a84cc776449f950c8..pull/594460/head))
Merge: [`b3cb9729f3ca8b3bcd55c3a448c99c8cdbf1c92e`](https://github.com/NixOS/nixpkgs/commit/b3cb9729f3ca8b3bcd55c3a448c99c8cdbf1c92e)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/48295277819/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/xlaqqrm864akaw0gn1qjbfbyf00jmk7x-python3.13-sherpa-onnx-2.0.3 \
  /nix/store/s8cynfb7xns935ckak3l19mkwvfn4gc0-nixpkgs-manual-27.05 \
  /nix/store/x3aqkpmgzv47kp86h9i3va5pw7vymlyf-python3.14-sherpa-onnx-2.0.3 \
  /nix/store/a7wsvmij6li55qnfbsxqw9q7ivzrqhfj-sherpa-onnx-2.0.3-python \
  /nix/store/l8nl6jl2lifnndr67svash81h5m0ldzp-frigate-0.18.3 \
  /nix/store/v4irj4gc0lhb3ifgxjj3dzs8ppn7n9rp-sherpa-onnx-2.0.3 \
  /nix/store/4429vdhyw81pwpcjymf1ghn94xhjqmf7-sherpa-onnx-2.0.3-debug \
  /nix/store/20qmci9rc7aq3jql01pxf8mvkdcdj1yf-fcitx5-vinput-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/clf6vyshn0absq9z1dplxpa8fbnsr546-sherpa-onnx-2.0.3-python \
  /nix/store/hyxdh7kkrpzfi7wkiw5jhj16an7yylfw-sherpa-onnx-2.0.3 \
  /nix/store/2mfcr8m0njpxn6jmc6r6msby532cb29k-python3.14-sherpa-onnx-2.0.3 \
  /nix/store/m3s1zn5ijky170lslhr4hn6kvhyksizz-sherpa-onnx-2.0.3-debug \
  /nix/store/6arhv3d1z1s2f1kbvg6lcx9qksn3d0cb-python3.13-sherpa-onnx-2.0.3 \
  /nix/store/rwws8kc2k6sap7bj87hmppblrr0792wy-frigate-0.18.3 \
  /nix/store/nv3yzdx0jh868l3alb795axf2crqhxyy-nixpkgs-manual-27.05 \
  /nix/store/bzvjh06nzv0mpvfvk8qr3fg25536lj2s-fcitx5-vinput-2.5.0
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- fcitx5-vinput
- python313Packages.sherpa-onnx
- sherpa-onnx
- python314Packages.sherpa-onnx
- frigate

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- fcitx5-vinput
- python314Packages.sherpa-onnx
- sherpa-onnx
- python313Packages.sherpa-onnx
- frigate
