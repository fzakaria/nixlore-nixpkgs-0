From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clever-tools: 5.2.0 -> 5.4.0
Date: Sat, 07 Nov 2026 08:33:26 +0000
Message-ID: <584135.c6704543400@nixpkgs.nixlore.dev>
In-Reply-To: <584135@nixpkgs.nixlore.dev>
References: <584135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584135#issuecomment-6704543400
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584135`
Commit: [`94c54c1fc7327ed032e4d8e574dafcb3db992ddf`](https://github.com/NixOS/nixpkgs/commit/94c54c1fc7327ed032e4d8e574dafcb3db992ddf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94c54c1fc7327ed032e4d8e574dafcb3db992ddf..pull/584135/head))
Merge: [`89b43ca34f85239098f5e281e763af8eabb3334a`](https://github.com/NixOS/nixpkgs/commit/89b43ca34f85239098f5e281e763af8eabb3334a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42355632041/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2hgl6jcij9n9b6zh0pc3sgwdjz2hhwk3-clever-tools-5.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7gi5krn5jd2nj306wvar44as24waq6c2-clever-tools-5.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7y1yb2v7dz9y67b4rzgwwk0xrchpb9g-clever-tools-5.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clever-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clever-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clever-tools
