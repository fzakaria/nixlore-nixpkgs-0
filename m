From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-markdown: 3.11.3.20261108 -> 3.11.4.20261206
Date: Sat, 28 Nov 2026 02:59:07 +0000
Message-ID: <594403.c7232718955@nixpkgs.nixlore.dev>
In-Reply-To: <594403@nixpkgs.nixlore.dev>
References: <594403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594403#issuecomment-7232718955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594403`
Commit: [`c8c628752f3a3eeb97c2448856e85f5849278e48`](https://github.com/NixOS/nixpkgs/commit/c8c628752f3a3eeb97c2448856e85f5849278e48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8c628752f3a3eeb97c2448856e85f5849278e48..pull/594403/head))
Merge: [`1bf0011456bccb20bab0502bdc431a62d5bcc37f`](https://github.com/NixOS/nixpkgs/commit/1bf0011456bccb20bab0502bdc431a62d5bcc37f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099970972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1c7gv7l4yv80mrpm60k5n7zpx90mihz-python3.13-types-markdown-3.11.3.20261122-dist \
  /nix/store/dcv4zp8vlqxilfkr8v9fc9fsk616hd0x-mkslides-2.0.24 \
  /nix/store/j689xa8s183vkldhi0m5v9vl3vda3apx-python3.13-types-markdown-3.11.3.20261122 \
  /nix/store/5ywckq5z3dqars0mvdq1rpgvd5a5yvhp-python3.14-types-markdown-3.11.3.20261122 \
  /nix/store/0lf64qrdndhx9j49yj1ap9j6jiwf433m-mkslides-2.0.24-dist \
  /nix/store/h4a1gchprfz5pf3i8qij4cl9iab4bysf-python3.14-types-markdown-3.11.3.20261122-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/293adlkcjp0xr9aw7bbixyf0vc98mdj1-python3.13-types-markdown-3.11.3.20261122 \
  /nix/store/pjfp99f57awxl0f5nry9mc93km3g3ivy-python3.13-types-markdown-3.11.3.20261122-dist \
  /nix/store/k4agbgp9pk4xhzpd5mzz28859f8mc7pw-mkslides-2.0.24 \
  /nix/store/fqagl8yl2kh36g4x72fykj9kjbcz42jp-python3.14-types-markdown-3.11.3.20261122 \
  /nix/store/rh5dph3bvi7jz6fd72vsm1d7h3483i2a-python3.14-types-markdown-3.11.3.20261122-dist \
  /nix/store/l0py7c9amwvj4zm7x54s902lphyk8xyl-mkslides-2.0.24-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyja7yhzrd0jdd2v4abbgypj9vdcnlrf-python3.13-types-markdown-3.11.3.20261122-dist \
  /nix/store/akhw84lxk6n9igdm7adj9xk8rva45h05-mkslides-2.0.24 \
  /nix/store/kr9bnw6hnf4lnk11x9532iwifr7aldy7-mkslides-2.0.24-dist \
  /nix/store/6rv8n0ha8nn2zabbisg2rrl8nrfrj0bm-python3.14-types-markdown-3.11.3.20261122-dist \
  /nix/store/276phlz7h6vm08lhavf4hnq6wwfhkh8d-python3.13-types-markdown-3.11.3.20261122 \
  /nix/store/539d09ws98fyr12r9k14pi62v9yn87cq-python3.14-types-markdown-3.11.3.20261122
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.types-markdown
- python314Packages.types-markdown
- mkslides

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.types-markdown
- python313Packages.types-markdown
- mkslides

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- mkslides
- python313Packages.types-markdown
- python314Packages.types-markdown
