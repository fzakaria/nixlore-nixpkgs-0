From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlementine-icons: 1.15.0 -> 1.17.1
Date: Fri, 23 Oct 2026 03:40:15 +0000
Message-ID: <558517.c6356810574@nixpkgs.nixlore.dev>
In-Reply-To: <558517@nixpkgs.nixlore.dev>
References: <558517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558517#issuecomment-6356810574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558517`
Commit: [`f53506498f747ffec3d82eac887e29b21eee3cbd`](https://github.com/NixOS/nixpkgs/commit/f53506498f747ffec3d82eac887e29b21eee3cbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f53506498f747ffec3d82eac887e29b21eee3cbd..pull/558517/head))
Merge: [`81deb004ff78bc13549c399c38fa108220fd1e21`](https://github.com/NixOS/nixpkgs/commit/81deb004ff78bc13549c399c38fa108220fd1e21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895636187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xadhgs15kjjfk0j1md1fvz60ih4ihh5l-qlementine-icons-1.16.1 \
  /nix/store/fwifvg55qgv33mxxnpx3dkkxqvdj5jqn-solarus-launcher-2.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dh045lib03sj4z9qbqq8877yz247zpny-solarus-launcher-2.1.4 \
  /nix/store/0qhppbkai1n36f390ah8j5lbnz43v8q8-qlementine-icons-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpp3ky7z3wjwv1vbqrdyk5v467ig9wrv-qlementine-icons-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- qlementine-icons
- solarus-launcher

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qlementine-icons
- solarus-launcher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qlementine-icons
