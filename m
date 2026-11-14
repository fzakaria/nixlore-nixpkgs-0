From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bodhi-client: 26.4.0 -> 26.11.0
Date: Sat, 14 Nov 2026 23:26:25 +0000
Message-ID: <588291.c6885873118@nixpkgs.nixlore.dev>
In-Reply-To: <588291@nixpkgs.nixlore.dev>
References: <588291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588291#issuecomment-6885873118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588291`
Commit: [`b608d653dddd455e445e4147863bf7a7cc2343f0`](https://github.com/NixOS/nixpkgs/commit/b608d653dddd455e445e4147863bf7a7cc2343f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b608d653dddd455e445e4147863bf7a7cc2343f0..pull/588291/head))
Merge: [`fd28b9cfa2fb7cd9a1f3f7df0c71d63655cb3367`](https://github.com/NixOS/nixpkgs/commit/fd28b9cfa2fb7cd9a1f3f7df0c71d63655cb3367)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43651934498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/csjfjyzzxkijj658ilykpsyxzfyh92bn-python3.14-bodhi-client-26.11.0-dist \
  /nix/store/rkbnrhcpi3ipv0imx0pds67l9d5w57ic-fedpkg-1.48-dist \
  /nix/store/6c34sf7bj0qw3wxr22ifyblx67kckvkl-python3.14-bodhi-client-26.11.0 \
  /nix/store/v5rw02hq4ckb10bbxszzp2q6bgk2ygfb-python3.13-bodhi-client-26.11.0 \
  /nix/store/b7xiyfzzaxz0kx91jvckb1vg5lggsvr9-fedpkg-1.48 \
  /nix/store/h4gqmiqrvabbcnqagnxy1f949smvmp80-python3.13-bodhi-client-26.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01qan2pf5zpjkcj790akrrkwyk2iqf58-fedpkg-1.48 \
  /nix/store/r35n8cxzzq1avdkzkm7ni4h0w56k7y5d-python3.13-bodhi-client-26.11.0-dist \
  /nix/store/ln3flnavsh2zk4sdlr70zfcyjwnyp5q6-python3.14-bodhi-client-26.11.0 \
  /nix/store/m497q3k3hj50glyyi4w6w2xma81wv50m-python3.13-bodhi-client-26.11.0 \
  /nix/store/gayc23fmkhnjwyxwyshz5pbcdjm10nyb-python3.14-bodhi-client-26.11.0-dist \
  /nix/store/whbqp79jx5j6rszzhy63adnvypp5w3pi-fedpkg-1.48-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yi9i8mai8vcyms2hr3v0q6jprdppy8v9-python3.14-bodhi-client-26.11.0 \
  /nix/store/4y6ak3vfjb1x4ci2kjvqc6r6xq2q9dj7-fedpkg-1.48 \
  /nix/store/gi29dbqhvick07wsjdv4fl3fv1wyjw1k-python3.14-bodhi-client-26.11.0-dist \
  /nix/store/b8na0z3ymk3rqkkwxr4k2p98dhh7h32p-fedpkg-1.48-dist \
  /nix/store/s529d8030cca5p8g72hgjjzafkkz29yy-python3.13-bodhi-client-26.11.0-dist \
  /nix/store/lxfbmih4zb76m0xh48v9y05ngml9h9rz-python3.13-bodhi-client-26.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bodhi-client
- python313Packages.bodhi-client
- fedpkg

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.bodhi-client
- python314Packages.bodhi-client
- fedpkg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- fedpkg
- python313Packages.bodhi-client
- python314Packages.bodhi-client
