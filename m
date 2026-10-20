From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psd-tools: 1.12.2 -> 1.27.0
Date: Tue, 20 Oct 2026 00:36:38 +0000
Message-ID: <575293.c6280521249@nixpkgs.nixlore.dev>
In-Reply-To: <575293@nixpkgs.nixlore.dev>
References: <575293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575293#issuecomment-6280521249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575293`
Commit: [`5008adeab68c8185d9384c6afd3bb38fca593151`](https://github.com/NixOS/nixpkgs/commit/5008adeab68c8185d9384c6afd3bb38fca593151) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5008adeab68c8185d9384c6afd3bb38fca593151..pull/575293/head))
Merge: [`e4e2685a254e16c1629ab548abc0f40b1591304e`](https://github.com/NixOS/nixpkgs/commit/e4e2685a254e16c1629ab548abc0f40b1591304e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39347364204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icjwbsgigai822fiyga9clxvifb8avmb-python3.13-psd-tools-1.25.0 \
  /nix/store/hpd0v1xgwi5s5g4awwpavdr095kpjcna-python3.13-psd-tools-1.25.0-dist \
  /nix/store/zx27pvsqgyzsqf9mpvnryv8yigwrvrdg-python3.14-psd-tools-1.25.0-dist \
  /nix/store/98d8l7w75sfrgwq3mhiw64zk1cw6llcg-python3.14-psd-tools-1.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdi1mxf484c4bd4pnl6rqigksasy1kvp-python3.14-psd-tools-1.25.0 \
  /nix/store/mbrazai8fz3paccpjgqcrlkd8pszpdk4-python3.14-psd-tools-1.25.0-dist \
  /nix/store/839dxn31h7qma5gwynf879ykgydd09j5-python3.13-psd-tools-1.25.0-dist \
  /nix/store/mn94qnbj6kcijkwpghfnv5yxn7cpymyd-python3.13-psd-tools-1.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87gc8yz0snpdm76pxylwq6dnrsn92q7d-python3.14-psd-tools-1.25.0-dist \
  /nix/store/ii1bqvsdz398bg61ypz445nziv1dm4bm-python3.14-psd-tools-1.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.psd-tools
- python314Packages.psd-tools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.psd-tools
- python314Packages.psd-tools

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.psd-tools

  :white_check_mark: 1 package built:

- python314Packages.psd-tools
