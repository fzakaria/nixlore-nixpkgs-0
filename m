From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl-bounce: 5.0.1 -> 6.0.0
Date: Tue, 20 Oct 2026 16:25:37 +0000
Message-ID: <572623.c6295752540@nixpkgs.nixlore.dev>
In-Reply-To: <572623@nixpkgs.nixlore.dev>
References: <572623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572623#issuecomment-6295752540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572623`
Commit: [`b8108e59ef48159c8de5835e727476d844bd4c2f`](https://github.com/NixOS/nixpkgs/commit/b8108e59ef48159c8de5835e727476d844bd4c2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8108e59ef48159c8de5835e727476d844bd4c2f..pull/572623/head))
Merge: [`a00ff4840e706909462ac24be8407963ea491ad0`](https://github.com/NixOS/nixpkgs/commit/a00ff4840e706909462ac24be8407963ea491ad0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39455740451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s6pyw5b96lvgs7v1l51kc1awnz9mah3k-python3.14-flufl-bounce-5.1.0-dist \
  /nix/store/521irm80mvgcayy52navn20gs5jk9vs6-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/h3mwnjwv1dknxnw86xqc21jjxmpgicqc-python3.14-mailman-3.3.10 \
  /nix/store/h5shzrhv2c44gmvrxlh17j4lynss5a26-python3.14-flufl-bounce-5.1.0 \
  /nix/store/rcchxdvcwd32myirdhmrl2jcmdnppafa-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/x1x7ag1hi3jl4nxqkq09fmckqk50sdn9-python3.14-mailman-3.3.10-dist \
  /nix/store/99sbl3kdyy9p8nvc4c8jnjcd0q3xpmyz-python3.13-flufl-bounce-5.1.0-dist \
  /nix/store/5dwrp3bjk3i4g1ngyv0sf53bi9n305m5-python3.13-flufl-bounce-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbkxkf36whzy3zr8bdlzjx58vksxc53f-python3.14-flufl-bounce-5.1.0 \
  /nix/store/17q0wk8j7v114n32l5lqqhqq5yp9f9m1-python3.14-flufl-bounce-5.1.0-dist \
  /nix/store/z0izwxmaps1j9aqcjc96jga32b7prsw6-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/dkdc9hgykc5wfwg5x5pff2c2zain340v-python3.14-mailman-3.3.10-dist \
  /nix/store/whx5r61fsgxz3nvlqdr2azj91jmwbsjn-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/4v0869rvycpdmpzm2cpr4nkaw0lkhmck-python3.13-flufl-bounce-5.1.0-dist \
  /nix/store/ji267qplbsbiy4h85hsccnjbvik06h1x-python3.13-flufl-bounce-5.1.0 \
  /nix/store/ij5rm06lv8acd7sz8xkm4q22kjrncw4j-python3.14-mailman-3.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2szwl4rxn9wx8pzg0xcjhv9ig764b4b-python3.13-flufl-bounce-5.1.0 \
  /nix/store/3xq0cyhp2mffj81477792lsgbxqzfmga-python3.14-flufl-bounce-5.1.0-dist \
  /nix/store/m44ynlnj2wab9bmwpjxjfxhrjipy227z-python3.14-flufl-bounce-5.1.0 \
  /nix/store/br3c2p66p42b5nsxdqx69g08jvlb1h1p-python3.13-flufl-bounce-5.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python314Packages.flufl-bounce
- python313Packages.flufl-bounce

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python314Packages.flufl-bounce
- python313Packages.flufl-bounce

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.flufl-bounce
- python314Packages.flufl-bounce
