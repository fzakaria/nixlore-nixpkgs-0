From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfd: 1.1.5 -> 1.1.6
Date: Thu, 22 Oct 2026 11:18:26 +0000
Message-ID: <565360.c6339449993@nixpkgs.nixlore.dev>
In-Reply-To: <565360@nixpkgs.nixlore.dev>
References: <565360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565360#issuecomment-6339449993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565360`
Commit: [`d2c7d3d372176cc833c3f752da55d0baa6697142`](https://github.com/NixOS/nixpkgs/commit/d2c7d3d372176cc833c3f752da55d0baa6697142) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2c7d3d372176cc833c3f752da55d0baa6697142..pull/565360/head))
Merge: [`64dd4d1112eeb241a51aae6c370b1ce54a11aaa1`](https://github.com/NixOS/nixpkgs/commit/64dd4d1112eeb241a51aae6c370b1ce54a11aaa1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39767220863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mr9p0jsyjl9657cq9ikvv018rnm64yp8-xfd-1.1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qv0q957pcmfa47i9h7bq4scbsdv51fff-xfd-1.1.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62h6ajh39v28749sbq2qkdqa3frgxk0x-xfd-1.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xfd
