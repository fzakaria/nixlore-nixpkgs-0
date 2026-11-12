From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.16.2 -> 5.16.3
Date: Thu, 12 Nov 2026 15:04:40 +0000
Message-ID: <587089.c6827267641@nixpkgs.nixlore.dev>
In-Reply-To: <587089@nixpkgs.nixlore.dev>
References: <587089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587089#issuecomment-6827267641
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587089`
Commit: [`9b5455122d1ca9abc09ed95fd65781839941c0bd`](https://github.com/NixOS/nixpkgs/commit/9b5455122d1ca9abc09ed95fd65781839941c0bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b5455122d1ca9abc09ed95fd65781839941c0bd..pull/587089/head))
Merge: [`c708f02747a3947a52e47185712b92faea06a00d`](https://github.com/NixOS/nixpkgs/commit/c708f02747a3947a52e47185712b92faea06a00d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43243453226/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rhwn3p9rfsa1i5wx7ya4sjqb7b1cv6p-ulauncher-5.16.3 \
  /nix/store/pv7ff5xl441qbwafpc7i0s925frhlk4s-ulauncher-5.16.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p73d5n8fp9qm7727spg2b7sxkcikrd09-ulauncher-5.16.3 \
  /nix/store/sdfagnzjqg52k56zvnpn4xf1qjk88scl-ulauncher-5.16.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ulauncher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ulauncher
