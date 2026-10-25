From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudcheck: 11.1.0 -> 11.2.0
Date: Sun, 25 Oct 2026 02:57:04 +0000
Message-ID: <576832.c6392698356@nixpkgs.nixlore.dev>
In-Reply-To: <576832@nixpkgs.nixlore.dev>
References: <576832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576832#issuecomment-6392698356
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576832`
Commit: [`3254b436137796a8ccaaeada8e415c3f703def37`](https://github.com/NixOS/nixpkgs/commit/3254b436137796a8ccaaeada8e415c3f703def37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3254b436137796a8ccaaeada8e415c3f703def37..pull/576832/head))
Merge: [`45f60768754274d10c9713d5a26f398c56072dee`](https://github.com/NixOS/nixpkgs/commit/45f60768754274d10c9713d5a26f398c56072dee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155404415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7jp8h9is7hc9hxk0l49m3agyp3hygvn7-python3.14-cloudcheck-11.2.0 \
  /nix/store/1hgbmd75dqmaxqxip68w24irhfk5n18q-python3.13-cloudcheck-11.2.0-dist \
  /nix/store/yriy54n56rrwxhaghin5r2lk7prnxxa1-python3.13-cloudcheck-11.2.0 \
  /nix/store/a6jqhf3ryvklvb6jjwaqdqfpb9xyrirc-python3.14-cloudcheck-11.2.0-dist \
  /nix/store/avcqbsnkvrapagifap43bc6qa65k5wnh-python3.14-cloudcheck-11.2.0 \
  /nix/store/r7h4yqlcdfs0vywlfv53s643cn3cblrx-python3.14-cloudcheck-11.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sr7b2nk28f9yzlrr0kkwy8hn8z3fq0pc-python3.13-cloudcheck-11.2.0-dist \
  /nix/store/7ymzppm69sxnkx5dhz73y88mm7pwd6j6-python3.14-cloudcheck-11.2.0 \
  /nix/store/59hvjm8jx0fb2fpx67fy4h145nkmg48m-python3.14-cloudcheck-11.2.0-dist \
  /nix/store/cn0qkbgry49xfdxja40hzgbnyc55rzv7-python3.14-cloudcheck-11.2.0-dist \
  /nix/store/3xincm3z6yzv9hp58kc8475vhd4k0nzp-python3.14-cloudcheck-11.2.0 \
  /nix/store/ff7skpj41dqzbdv2ank1wni3cnlgrmzh-python3.13-cloudcheck-11.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mxxdqybl6l81hqhhsawrf8m8cyz7c9n-python3.14-cloudcheck-11.2.0 \
  /nix/store/rf8adwq9rd6kbk3mrvz6ml8yaqzfyqbj-python3.14-cloudcheck-11.2.0-dist \
  /nix/store/kgbpw1444fh4vgvf157p9a1i4m8bjjg6-python3.14-cloudcheck-11.2.0 \
  /nix/store/2qdf5fqzickklin1zglkcpmdl6xjgm7q-python3.14-cloudcheck-11.2.0-dist \
  /nix/store/vwi7w93p7xhn88kszpqb9z4dqcj4wr9w-python3.13-cloudcheck-11.2.0-dist \
  /nix/store/7y0sbm2v807cp10spj5ws8x5j2bv1frj-python3.13-cloudcheck-11.2.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- baddns
- bbot

  :white_check_mark: 3 packages built:

- cloudcheck
- python313Packages.cloudcheck
- python314Packages.cloudcheck

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- baddns
- bbot

  :white_check_mark: 3 packages built:

- cloudcheck
- python314Packages.cloudcheck
- python313Packages.cloudcheck

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- baddns
- bbot

  :white_check_mark: 3 packages built:

- cloudcheck
- python313Packages.cloudcheck
- python314Packages.cloudcheck
