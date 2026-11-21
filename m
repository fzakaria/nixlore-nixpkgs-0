From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf-bin: 3.12.1 -> 3.14.0
Date: Sat, 21 Nov 2026 23:49:25 +0000
Message-ID: <591070.c7071127775@nixpkgs.nixlore.dev>
In-Reply-To: <591070@nixpkgs.nixlore.dev>
References: <591070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591070#issuecomment-7071127775
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591070`
Commit: [`99f15a6bf785a1a8f73cf99ff601a7f10948e03c`](https://github.com/NixOS/nixpkgs/commit/99f15a6bf785a1a8f73cf99ff601a7f10948e03c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99f15a6bf785a1a8f73cf99ff601a7f10948e03c..pull/591070/head))
Merge: [`34c0bb300db33d6ffd892d9ec7f93785970ef12c`](https://github.com/NixOS/nixpkgs/commit/34c0bb300db33d6ffd892d9ec7f93785970ef12c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962944442/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6kx0qdmq9sg7ni113v0sq3sjp3pcrryf-werf-bin-2.84.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bc5zgj2w8bvzm6xmay7qj6g3fpxadv49-werf-bin-2.84.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53ywwpbhgp43qljgfj74ck7i610b7rfz-werf-bin-2.84.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- werf-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- werf-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- werf-bin
