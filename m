From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karton-config-extractor: 2.3.2 -> 3.0.0
Date: Sat, 21 Nov 2026 21:41:04 +0000
Message-ID: <591469.c7069646082@nixpkgs.nixlore.dev>
In-Reply-To: <591469@nixpkgs.nixlore.dev>
References: <591469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591469#issuecomment-7069646082
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591469`
Commit: [`a309b9404fd08b2a7eec7750bbcd8acce0997e01`](https://github.com/NixOS/nixpkgs/commit/a309b9404fd08b2a7eec7750bbcd8acce0997e01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a309b9404fd08b2a7eec7750bbcd8acce0997e01..pull/591469/head))
Merge: [`2fdeaa48dff701aa134e08af1eaa6ebba95c6221`](https://github.com/NixOS/nixpkgs/commit/2fdeaa48dff701aa134e08af1eaa6ebba95c6221)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952395130/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3nv3v06pm0i8qckbpp1dglawpp6j5cf-python3.14-karton-config-extractor-3.0.0-dist \
  /nix/store/w6jpr916814s03yp6mnr8wqiw3zr4qbr-python3.13-karton-config-extractor-3.0.0 \
  /nix/store/ma0sn06x4iyw80rcpsacfxzk1h6dwn50-python3.14-karton-config-extractor-3.0.0 \
  /nix/store/ijnpgw8c2angryp03vcp7lhl2zilpxsy-python3.13-karton-config-extractor-3.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rpl1dfhjc3ii54zp9wqk50pkry001cc-python3.14-karton-config-extractor-3.0.0 \
  /nix/store/qykc4j6dq2kk30yncvy398ki8n772387-python3.13-karton-config-extractor-3.0.0 \
  /nix/store/nxjrinpq5i6mffmjxz4p0kd0dx30i1a3-python3.14-karton-config-extractor-3.0.0-dist \
  /nix/store/4iw68kd8awq9vfzc56ldllgj46n430dj-python3.13-karton-config-extractor-3.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ni95i3zpg7r3xk0f5j7zxl4dlv76lvj-python3.13-karton-config-extractor-3.0.0 \
  /nix/store/fwb08lpnlb0zhz77dxdgy2rvykzvnl08-python3.13-karton-config-extractor-3.0.0-dist \
  /nix/store/py48as14xp2g8cmpx0bp2bwsnwfkl0yz-python3.14-karton-config-extractor-3.0.0-dist \
  /nix/store/0k80g0qnsnj9hnhc4120h7qd9y3rk6ys-python3.14-karton-config-extractor-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.karton-config-extractor
- python313Packages.karton-config-extractor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.karton-config-extractor
- python314Packages.karton-config-extractor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.karton-config-extractor
- python314Packages.karton-config-extractor
