From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 06.03.06 -> 06.03.09
Date: Sat, 28 Nov 2026 03:15:26 +0000
Message-ID: <594378.c7232924611@nixpkgs.nixlore.dev>
In-Reply-To: <594378@nixpkgs.nixlore.dev>
References: <594378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594378#issuecomment-7232924611
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594378`
Commit: [`4d993fef096aaf3020342eec44dac1b8ac3b3c06`](https://github.com/NixOS/nixpkgs/commit/4d993fef096aaf3020342eec44dac1b8ac3b3c06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d993fef096aaf3020342eec44dac1b8ac3b3c06..pull/594378/head))
Merge: [`32db875f085d2f98a6e3c89f7c2cea7c818b0a3b`](https://github.com/NixOS/nixpkgs/commit/32db875f085d2f98a6e3c89f7c2cea7c818b0a3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46100988260/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/387b9nhv973154xr0v801fb4i67adlcm-wyrd-1.7.4 \
  /nix/store/409742663si72z8sa6vqswhpjp4cfd95-remind-06.03.09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdzkbgwjw6nwhy5qwc2d2d50d6saq52i-remind-06.03.09 \
  /nix/store/9h7hdhs98s0dv6z5ybkf0qyv3ndiqa5s-wyrd-1.7.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/177zlq528h9c3dlkf1rij2458v2xiy4k-remind-06.03.09 \
  /nix/store/civdp5s55mh2vprj45llpgb8bfrabygk-wyrd-1.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- remind
- wyrd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- remind
- wyrd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- remind
- wyrd
