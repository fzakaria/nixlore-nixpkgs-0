From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bx-python: 0.14.0 -> 0.15.1
Date: Fri, 23 Oct 2026 03:49:27 +0000
Message-ID: <558193.c6356919333@nixpkgs.nixlore.dev>
In-Reply-To: <558193@nixpkgs.nixlore.dev>
References: <558193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558193#issuecomment-6356919333
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558193`
Commit: [`3269b5b5c544903b15296b53183c9ff521d20cbc`](https://github.com/NixOS/nixpkgs/commit/3269b5b5c544903b15296b53183c9ff521d20cbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3269b5b5c544903b15296b53183c9ff521d20cbc..pull/558193/head))
Merge: [`598d2bc2592f4ec8f5d4ae0384661bac8b2a93de`](https://github.com/NixOS/nixpkgs/commit/598d2bc2592f4ec8f5d4ae0384661bac8b2a93de)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39896487897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di0z7g2r4fxl9gkzqxh8lyhmsqdi39jy-hap.py-0.3.15 \
  /nix/store/l09l57gbmm5zr1v309pbg4fi4idc82dn-python3.13-bx-python-0.15.1-dist \
  /nix/store/hv2hqq487j7crzwwcz4j4drxwzv7y6ls-python3.14-bx-python-0.15.1 \
  /nix/store/cxd3mgnfan6csyxy23x5wv5427wlbqfz-python3.14-bx-python-0.15.1-dist \
  /nix/store/0vajfc4jcn6s4s58yjs2ga65y1p9bc0g-python3.13-bx-python-0.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.bx-python
- python313Packages.bx-python
- hap-py

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
