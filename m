From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-ibm-models: 3.14.0 -> 4.0.4
Date: Mon, 02 Nov 2026 12:02:33 +0000
Message-ID: <557498.c6576640227@nixpkgs.nixlore.dev>
In-Reply-To: <557498@nixpkgs.nixlore.dev>
References: <557498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557498#issuecomment-6576640227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 557498`
Commit: [`f28643f360de978f950b6f1b94e97aa7d5d2bbf1`](https://github.com/NixOS/nixpkgs/commit/f28643f360de978f950b6f1b94e97aa7d5d2bbf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f28643f360de978f950b6f1b94e97aa7d5d2bbf1..pull/557498/head))
Merge: [`1bb718f0bb8105a23fc8218235215f572dcfa0c3`](https://github.com/NixOS/nixpkgs/commit/1bb718f0bb8105a23fc8218235215f572dcfa0c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41425048088/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lk49zqhg2jmaxrllj7rhyk0q3dlhmxf1-python3.14-docling-ibm-models-4.0.4 \
  /nix/store/2ilgcbsbhzhpw92my8rq1aim54f0vwl8-python3.14-docling-ibm-models-4.0.4-dist \
  /nix/store/l1jrvyfnhzj8slnv2pbl2c04dg87chc6-python3.13-docling-ibm-models-4.0.4 \
  /nix/store/fxbchnw7pgv7y5ip78jl1vyrn86m6wlz-python3.13-docling-ibm-models-4.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/17pg2hg1gnqarqnaygb77mxx7mv62wzi-python3.14-docling-ibm-models-4.0.4 \
  /nix/store/bbqi2ny4iys0raplr7hk6v9l095g0rin-python3.14-docling-ibm-models-4.0.4-dist \
  /nix/store/jlkpbpx9xk5psywzlcgj8k8xqg0fgvhv-python3.13-docling-ibm-models-4.0.4 \
  /nix/store/0yqj2y0r28by1k69c32v9j8nl93ks7py-python3.13-docling-ibm-models-4.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79ma7syy1rnzz6ha3gk6f5bwhkha4x94-python3.13-docling-ibm-models-4.0.4 \
  /nix/store/3d7p3dnfbkqiaiaxxppn139xg762n7zi-python3.14-docling-ibm-models-4.0.4 \
  /nix/store/shrahdj4vyxrkqfva488h54lbaq16hh4-python3.14-docling-ibm-models-4.0.4-dist \
  /nix/store/9vn28l0fjlwl2220wf5fxzyvnndr80zr-python3.13-docling-ibm-models-4.0.4-dist
```
---
### `x86_64-linux`

  :x: 14 packages failed to build:

- docling
- python313Packages.docling
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.docling
- python314Packages.docling-mcp
- python314Packages.docling-jobkit
- python314Packages.docling-slim
- python314Packages.docling-serve
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.docling-ibm-models
- python314Packages.docling-ibm-models

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- python313Packages.docling
- docling
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.docling
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.docling-ibm-models
- python314Packages.docling-ibm-models

---
### `aarch64-darwin` (sandbox = true)

  :x: 11 packages failed to build:

- docling
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.docling-ibm-models
- python314Packages.docling-ibm-models
