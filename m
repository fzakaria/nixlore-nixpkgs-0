From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-ibm-models: 3.14.0 -> 4.0.4
Date: Fri, 23 Oct 2026 06:51:02 +0000
Message-ID: <557498.c6359255253@nixpkgs.nixlore.dev>
In-Reply-To: <557498@nixpkgs.nixlore.dev>
References: <557498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557498#issuecomment-6359255253
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557498`
Commit: [`0d286218ca55ffb46c48f5ebc980100d246c3633`](https://github.com/NixOS/nixpkgs/commit/0d286218ca55ffb46c48f5ebc980100d246c3633) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d286218ca55ffb46c48f5ebc980100d246c3633..pull/557498/head))
Merge: [`66a383545ef7d4401b79e4422862258d68f9c364`](https://github.com/NixOS/nixpkgs/commit/66a383545ef7d4401b79e4422862258d68f9c364)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39902489977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hcms1p604qhvb5d5xxin5h1cbx8pbgi-python3.13-docling-ibm-models-4.0.3 \
  /nix/store/nzbxnsazvn5dwa1yax6waiqxsgcp6q4a-python3.14-docling-ibm-models-4.0.3-dist \
  /nix/store/kpkcac1hrsx3mlb3z0fk2nzqa7cbkrxk-python3.13-docling-ibm-models-4.0.3-dist \
  /nix/store/ky21xhn7s1a25if39ivlq5ip7z7qmy2a-python3.14-docling-ibm-models-4.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwfd6fxrf5x9ig7yix69a3dqs3yrr6an-python3.14-docling-ibm-models-4.0.3 \
  /nix/store/7j5zq27i4g0g190r2g92q96fdx83j04q-python3.14-docling-ibm-models-4.0.3-dist \
  /nix/store/i4bcjn7r4j29h1q8p257kgsgqciw3ig6-python3.13-docling-ibm-models-4.0.3-dist \
  /nix/store/0qsm5pzp3kl28ws9f8mf4bq8ajh3ahjb-python3.13-docling-ibm-models-4.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dy83fqvdri94p5zxdfs8l1hy03rbsjmd-python3.13-docling-ibm-models-4.0.3 \
  /nix/store/h37nybbg2ry5hf8642b67x6049iphdzm-python3.14-docling-ibm-models-4.0.3 \
  /nix/store/yg71cykmb1kh299b2bbz481hh7ih3cbn-python3.14-docling-ibm-models-4.0.3-dist \
  /nix/store/sx8aigbqggksjpp70pnycgxfjcqbh9xc-python3.13-docling-ibm-models-4.0.3-dist
```
---
### `x86_64-linux`

  :x: 14 packages failed to build:

- docling
- python313Packages.docling
- docling-serve
- python313Packages.docling-jobkit
- python313Packages.docling-slim
- python313Packages.docling-mcp
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python313Packages.docling-serve
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 2 packages built:

- python313Packages.docling-ibm-models
- python314Packages.docling-ibm-models

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- docling
- python313Packages.docling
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
