From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clouddrive2: 1.1.2 -> 1.1.3
Date: Fri, 30 Oct 2026 06:03:18 +0000
Message-ID: <580404.c6516166629@nixpkgs.nixlore.dev>
In-Reply-To: <580404@nixpkgs.nixlore.dev>
References: <580404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580404#issuecomment-6516166629
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580404`
Commit: [`118ff4a31ce7c6f6c459669f9a80940ec3023094`](https://github.com/NixOS/nixpkgs/commit/118ff4a31ce7c6f6c459669f9a80940ec3023094) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/118ff4a31ce7c6f6c459669f9a80940ec3023094..pull/580404/head))
Merge: [`6ffa95409a8925234c92998c17d52f4b723997ad`](https://github.com/NixOS/nixpkgs/commit/6ffa95409a8925234c92998c17d52f4b723997ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011283655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4i5if5d64xn6qnl17aich2p6mrfyi4n-clouddrive2-1.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i3fdhj5syhr2vhzr2ryn7lacq3nyi4ry-clouddrive2-1.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbb49np940iladgghaxirs0cqfd6i3wc-clouddrive2-1.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clouddrive2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clouddrive2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clouddrive2
