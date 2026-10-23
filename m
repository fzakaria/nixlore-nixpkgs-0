From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Fri, 23 Oct 2026 22:25:53 +0000
Message-ID: <576986.c6375958560@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6375958560
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576986`
Commit: [`93fcc51e7131b18c22f94859dc7225c8cd3d376e`](https://github.com/NixOS/nixpkgs/commit/93fcc51e7131b18c22f94859dc7225c8cd3d376e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93fcc51e7131b18c22f94859dc7225c8cd3d376e..pull/576986/head))
Merge: [`e5d57b43d50ad08976cfc7384bcce385fbb6e083`](https://github.com/NixOS/nixpkgs/commit/e5d57b43d50ad08976cfc7384bcce385fbb6e083)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032985244/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhcm6qh98i1gx271zmgfh28pb10jwk7w-z-library-desktop-3.2.1 \
  /nix/store/ffv8xbjs656qvfyyciavwwms2zwmxciz-xray-26.10.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jgspv0j3gf7zjwnh1pksh3jzym6vb741-z-library-desktop-3.2.1 \
  /nix/store/vr63vmzc69ir9bwl9jhv2k8n7ais6g0j-xray-26.10.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/18pgx4zwca234bxhckls943siyj9vygs-xray-26.10.21
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- xray
- z-library-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- xray
- z-library-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xray
