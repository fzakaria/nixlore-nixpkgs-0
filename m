From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Wed, 09 Dec 2026 15:09:12 +0000
Message-ID: <594460.c7555551154@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7555551154
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209150912.lZ-TTdsPov4kcLt4n19ffbp1RQQm7s8veKay8bsarJU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594460`
Commit: [`c220fc519fd74c1555f3389a84cc776449f950c8`](https://github.com/NixOS/nixpkgs/commit/c220fc519fd74c1555f3389a84cc776449f950c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c220fc519fd74c1555f3389a84cc776449f950c8..pull/594460/head))
Merge: [`b3cb9729f3ca8b3bcd55c3a448c99c8cdbf1c92e`](https://github.com/NixOS/nixpkgs/commit/b3cb9729f3ca8b3bcd55c3a448c99c8cdbf1c92e)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/48326712098/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/7yj1h2b62axgkiwl8nnb4rb8dk6kabl0-python3.14-sherpa-onnx-2.0.3 \
  /nix/store/5qrdrh8qwfxryp5xp2bp15masfz7mn58-sherpa-onnx-2.0.3-python \
  /nix/store/dz7b4m5y4pzvpnlfh3sqs98fs0pwwc72-nixpkgs-manual-27.05 \
  /nix/store/3aymw3iahplqvkcapd7q811j2nqjy2xm-sherpa-onnx-2.0.3 \
  /nix/store/ljc99154wjxq71v9prbny2ra8l8apkj4-python3.13-sherpa-onnx-2.0.3
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
