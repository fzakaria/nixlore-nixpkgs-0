From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutorrent: 5.3.12 -> 5.3.19
Date: Fri, 30 Oct 2026 19:40:28 +0000
Message-ID: <559971.c6531957872@nixpkgs.nixlore.dev>
In-Reply-To: <559971@nixpkgs.nixlore.dev>
References: <559971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559971#issuecomment-6531957872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559971`
Commit: [`c7e88d401ce218bfbf39047f6c8c1941dc6641a0`](https://github.com/NixOS/nixpkgs/commit/c7e88d401ce218bfbf39047f6c8c1941dc6641a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7e88d401ce218bfbf39047f6c8c1941dc6641a0..pull/559971/head))
Merge: [`ce3c1ac5de77b0dafe2ec1fab61172b4157cc4c6`](https://github.com/NixOS/nixpkgs/commit/ce3c1ac5de77b0dafe2ec1fab61172b4157cc4c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41116430227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4rj40ziw39fwhgssyqcpppbx9ggcwn2-rutorrent-5.3.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bp72k4nrlslqlx9rwjvla4pfqah0psfc-rutorrent-5.3.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/264qbngrqd5vzl4xnvpjcliasfgr62y2-rutorrent-5.3.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rutorrent
