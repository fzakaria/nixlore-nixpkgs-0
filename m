From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymssql: 2.3.13 -> 2.4.7
Date: Mon, 26 Oct 2026 21:31:29 +0000
Message-ID: <558941.c6427827160@nixpkgs.nixlore.dev>
In-Reply-To: <558941@nixpkgs.nixlore.dev>
References: <558941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558941#issuecomment-6427827160
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026213129.WNd2w6PplOnse14ni0cCXNuoA_U5mgfLx3kR172oDQo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558941`
Commit: [`79a5a5b7713b1c7ac9b6b16c2226e9e50781cfcf`](https://github.com/NixOS/nixpkgs/commit/79a5a5b7713b1c7ac9b6b16c2226e9e50781cfcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79a5a5b7713b1c7ac9b6b16c2226e9e50781cfcf..pull/558941/head))
Merge: [`2016a9cc0998bdc1448e093ddc3b6057c1e1111c`](https://github.com/NixOS/nixpkgs/commit/2016a9cc0998bdc1448e093ddc3b6057c1e1111c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404210570/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b24i57qmc620fif5ikagb2s056xic9hq-python3.13-pymssql-2.4.5-dist \
  /nix/store/l8n0cqn3nnlinwz2wd5lfqmmjk33pzw5-python3.13-pymssql-2.4.5 \
  /nix/store/2p6p23y7xl5z9zghm6yv0hlih118qjzb-python3.14-pymssql-2.4.5-dist \
  /nix/store/xkgl0j1vj4vvq8jqad6fkvkihkwmn679-python3.14-pymssql-2.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0vs0xk6xn4r37hrzap77lc0qrn92npy-python3.14-pymssql-2.4.5 \
  /nix/store/pxs3897sffyg57b5nnjlhrba3sc2azhq-python3.13-pymssql-2.4.5-dist \
  /nix/store/kg2dsf8qxngb2f1ilxz9iqjk8k2cwzhj-python3.14-pymssql-2.4.5-dist \
  /nix/store/5aby4mjz40gnczdylyfmiik46n42c293-python3.13-pymssql-2.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pymssql
- python314Packages.pymssql

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pymssql
- python314Packages.pymssql

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pymssql
- python314Packages.pymssql
