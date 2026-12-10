From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Thu, 10 Dec 2026 08:30:41 +0000
Message-ID: <594460.c7580043054@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7580043054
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
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/48500413815/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/qvx5akqrfswnjvb8fjmfkpj3mh3nz7yb-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/lyr0wd4dlbbyp7jpfr0s1mqirg13dyqn-sherpa-onnx-2.0.4-python \
  /nix/store/07q7mab7996p8jrj36nbhqwknjhnrkwx-nixpkgs-manual-27.05 \
  /nix/store/mnplzxjy1v7k037bnsyzxcw1drhkrgjw-sherpa-onnx-2.0.4 \
  /nix/store/h4lws50wp7jag2s6dz70xz8mlk5q80zm-python3.13-sherpa-onnx-2.0.4
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
