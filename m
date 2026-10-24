From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.napari: 0.7.1 -> 0.8.0
Date: Sat, 24 Oct 2026 23:00:23 +0000
Message-ID: <542021.c6390626076@nixpkgs.nixlore.dev>
In-Reply-To: <542021@nixpkgs.nixlore.dev>
References: <542021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542021#issuecomment-6390626076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542021 --eval local`
Commit: [`99553eb2d1e45a5ba252fb43ac65ca576d16a6ae`](https://github.com/NixOS/nixpkgs/commit/99553eb2d1e45a5ba252fb43ac65ca576d16a6ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99553eb2d1e45a5ba252fb43ac65ca576d16a6ae..pull/542021/head))
Merge: [`9c548112e1b604bdc30db92180292c5f26af43f1`](https://github.com/NixOS/nixpkgs/commit/9c548112e1b604bdc30db92180292c5f26af43f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40135808928/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/npd2ymaxk6k1559wy9gi81br8q60a9sl-python3.14-napari-0.8.0-dist \
  /nix/store/a9f6s6skap66609v2f0kfjzlwjn5dsy6-python3.14-napari-0.8.0 \
  /nix/store/b28vlx8ad4a7dqcg2qzbq58q6bzl02y4-python3.14-napari-0.8.0 \
  /nix/store/h610sbhbh47cw43m7hnbcaqmf3lsiyk8-python3.13-napari-0.8.0-dist \
  /nix/store/1jhk54k327yi7d65g4scpfd8gz8x6jh0-python3.13-napari-0.8.0 \
  /nix/store/xlqhsd3n5kln54sr6lc7xhcqh931bgzm-python3.14-napari-0.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/237i7gx0fqkgjn3810bwqx6jqj33r9sl-python3.14-napari-0.8.0-dist \
  /nix/store/n8nlnz4v6x2dp1jcl199arbg280dz0av-python3.13-napari-0.8.0 \
  /nix/store/1m6b4vl7bb1qk45qk4afa77mv3rx3r4a-python3.14-napari-0.8.0 \
  /nix/store/kg7ck0ra8i252zsphvg3blsipsm4h3rw-python3.13-napari-0.8.0-dist \
  /nix/store/x07k6d82wfd6dgj14w4mm7036675win9-python3.14-napari-0.8.0-dist \
  /nix/store/bnvzqyxikfmzl3zjrcm3dyaayd592123-python3.14-napari-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.napari
- napari
- python314Packages.napari

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- napari
- python314Packages.napari
- python313Packages.napari
