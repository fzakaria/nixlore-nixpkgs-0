From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prophet: 1.3.0 -> 1.5.0
Date: Fri, 23 Oct 2026 14:05:34 +0000
Message-ID: <550886.c6366755973@nixpkgs.nixlore.dev>
In-Reply-To: <550886@nixpkgs.nixlore.dev>
References: <550886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550886#issuecomment-6366755973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550886`
Commit: [`0f308c1a48a27029c41f059971be31cbb6665733`](https://github.com/NixOS/nixpkgs/commit/0f308c1a48a27029c41f059971be31cbb6665733) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f308c1a48a27029c41f059971be31cbb6665733..pull/550886/head))
Merge: [`091e3729f2715304d98f35c1fc795ec6b96f979f`](https://github.com/NixOS/nixpkgs/commit/091e3729f2715304d98f35c1fc795ec6b96f979f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39955279328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yb43gkbsikxxqn4r6ccpqccz9kkxyr16-python3.13-prophet-1.5.0-dist \
  /nix/store/2nz3fd5kkwxjqfvg50zc5d27shvzjahm-python3.13-prophet-1.5.0 \
  /nix/store/mrnvkmsgxgd2w6nw4sz6bw4dpirk3wvb-python3.14-prophet-1.5.0-dist \
  /nix/store/acv24w7hsmdnnw3nz6s04h7v53cahwjw-python3.14-prophet-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36avqnbzqdg6q5d6v43bbxkhh1592wmb-python3.13-prophet-1.5.0-dist \
  /nix/store/xrsfs0bflyr08l267lmgdfc6c8c4kdz1-python3.14-prophet-1.5.0-dist \
  /nix/store/m530d5apghs5cvsi7dnzw9xwfckkq565-python3.13-prophet-1.5.0 \
  /nix/store/zvivq78zjxqcdp3g220fmccricvaq16s-python3.14-prophet-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5z4g2sbks1hnsc1nn3f175fghjx3n12i-python3.14-prophet-1.5.0 \
  /nix/store/zza209gs92kz4cqfn017icg4mpm4xq9z-python3.13-prophet-1.5.0-dist \
  /nix/store/r72m4gzdn89szi37xycv2kp706jy6ija-python3.13-prophet-1.5.0 \
  /nix/store/xpwaxyybpra3yhcy9373bmqrfws75d6g-python3.14-prophet-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.prophet
- python313Packages.prophet

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.prophet
- python314Packages.prophet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.prophet
- python314Packages.prophet
