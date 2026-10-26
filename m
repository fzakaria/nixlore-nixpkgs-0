From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] officecli: 1.0.146 -> 1.0.160
Date: Mon, 26 Oct 2026 04:20:41 +0000
Message-ID: <562539.c6408151065@nixpkgs.nixlore.dev>
In-Reply-To: <562539@nixpkgs.nixlore.dev>
References: <562539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562539#issuecomment-6408151065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562539`
Commit: [`77718b5793a2809986e8b3c6b3ae71ffec06435e`](https://github.com/NixOS/nixpkgs/commit/77718b5793a2809986e8b3c6b3ae71ffec06435e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77718b5793a2809986e8b3c6b3ae71ffec06435e..pull/562539/head))
Merge: [`d418d12467466b5e41727e4fb08207fef2e50138`](https://github.com/NixOS/nixpkgs/commit/d418d12467466b5e41727e4fb08207fef2e50138)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267395261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzdsajy9a0074q1b67rs6g2agn3slccc-officecli-1.0.158
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlwcd361clyhd11356jjhjjcmwk98qak-officecli-1.0.158
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- officecli
