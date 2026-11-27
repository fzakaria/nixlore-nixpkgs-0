From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libipld: 3.5.0 -> 4.0.0
Date: Fri, 27 Nov 2026 22:59:07 +0000
Message-ID: <594210.c7229776746@nixpkgs.nixlore.dev>
In-Reply-To: <594210@nixpkgs.nixlore.dev>
References: <594210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594210#issuecomment-7229776746
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594210`
Commit: [`e682e1db4f17d0d550bf8eb778b1958935f14dd7`](https://github.com/NixOS/nixpkgs/commit/e682e1db4f17d0d550bf8eb778b1958935f14dd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e682e1db4f17d0d550bf8eb778b1958935f14dd7..pull/594210/head))
Merge: [`439306cd2c764c548c8c10aa0739521e54ebb3c1`](https://github.com/NixOS/nixpkgs/commit/439306cd2c764c548c8c10aa0739521e54ebb3c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46078766621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djmpnhdzj0z8sxkl80lpkv6j7i3zkywh-python3.14-libipld-4.0.0-dist \
  /nix/store/r8kvy1blixnf56n83wk4978dnjk2g1rr-python3.13-libipld-4.0.0-dist \
  /nix/store/617pv5m033pxwlvn1xf6yydcr5ih0cha-python3.14-libipld-4.0.0 \
  /nix/store/2k9vnw2n40nvr8xi62ajpqas55hssql1-python3.13-libipld-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0jdbgs5m94fcwfzk43k4kqw8gqy6iqq4-python3.13-libipld-4.0.0-dist \
  /nix/store/nsqz6whg4wlrb99dn85vw300hmkwxzl9-python3.13-libipld-4.0.0 \
  /nix/store/cc0pqfcc0wh74vsljwd61ixvwinchrdl-python3.14-libipld-4.0.0 \
  /nix/store/k6vh8nky4r489zbdag0kcf08yhalmkz8-python3.14-libipld-4.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i3gsscibkypgsii6ylz2zx6pphgxx08n-python3.14-libipld-4.0.0-dist \
  /nix/store/0a8wm4faa1k72sm92k3mki6h1566qdk4-python3.14-libipld-4.0.0 \
  /nix/store/lhwzd7kipdcwv2fg76r1dwl422qp01l1-python3.13-libipld-4.0.0-dist \
  /nix/store/752ga7fd3khxfna1s68y9sfld56cilk6-python3.13-libipld-4.0.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.atproto
- python314Packages.atproto

  :white_check_mark: 2 packages built:

- python313Packages.libipld
- python314Packages.libipld

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.atproto
- python313Packages.atproto

  :white_check_mark: 2 packages built:

- python314Packages.libipld
- python313Packages.libipld

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.atproto
- python314Packages.atproto

  :white_check_mark: 2 packages built:

- python313Packages.libipld
- python314Packages.libipld
