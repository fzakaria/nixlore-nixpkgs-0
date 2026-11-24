From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.14.1 -> 0.15.0
Date: Tue, 24 Nov 2026 21:02:03 +0000
Message-ID: <592561.c7144386026@nixpkgs.nixlore.dev>
In-Reply-To: <592561@nixpkgs.nixlore.dev>
References: <592561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592561#issuecomment-7144386026
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592561`
Commit: [`59a3c4efc51241b602804da8f6a8638a8a7ab5a9`](https://github.com/NixOS/nixpkgs/commit/59a3c4efc51241b602804da8f6a8638a8a7ab5a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59a3c4efc51241b602804da8f6a8638a8a7ab5a9..pull/592561/head))
Merge: [`968773cf47ba24c27237ef75e1790bf6368ec573`](https://github.com/NixOS/nixpkgs/commit/968773cf47ba24c27237ef75e1790bf6368ec573)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45485563009/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr6kdwqd4962fvb9ccr93jnxcsgjqzc0-python3.14-pynitrokey-0.15.0-dist \
  /nix/store/kc3z9kvjlgzmxaam5wbwhkhqnq3q2qb7-python3.13-pynitrokey-0.15.0 \
  /nix/store/3as4b0911056dppf242ljfg3cxpkv5fd-python3.14-pynitrokey-0.15.0-dist \
  /nix/store/7r438qa0l57m8sgjg4ycqixcq27w7r07-python3.13-pynitrokey-0.15.0-dist \
  /nix/store/45biavz516l112nbn69gmkc02b9iq56x-python3.14-pynitrokey-0.15.0 \
  /nix/store/807gjanafa4688iq9zs2la6qv009pz82-python3.14-pynitrokey-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azmjpfng860fp1njzmn94saw20l1yxa4-python3.14-pynitrokey-0.15.0 \
  /nix/store/djh8s91vij0rxr2pmj52wwl71vm6l9g2-python3.14-pynitrokey-0.15.0 \
  /nix/store/sgf8bnvi5558qk5g9x0fxpq506pkhlpw-python3.13-pynitrokey-0.15.0-dist \
  /nix/store/dxzgpixs5s11khfa32hnfmg0p62vfsyd-python3.14-pynitrokey-0.15.0-dist \
  /nix/store/0bxc2vqqq6dajjsq5ra0x7vqqbx7s0f8-python3.13-pynitrokey-0.15.0 \
  /nix/store/cjb02dmyp7ds99kfaa734pj3yc00mhk6-python3.14-pynitrokey-0.15.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c20v8zkg1hsa79lv8r9nwwqy321zkgfx-python3.14-pynitrokey-0.15.0-dist \
  /nix/store/4mgxrs3x2zfldsvq3fkfg25rwznl07c7-python3.13-pynitrokey-0.15.0 \
  /nix/store/50310wk1xg4977fyhp4z6v2blqb02hha-python3.13-pynitrokey-0.15.0-dist \
  /nix/store/93bcrabvs0hirzbp3b0dajalvvzzf0gg-python3.14-pynitrokey-0.15.0 \
  /nix/store/xs7zl92fvrv7d85lhyhywcjq07i0lxd6-python3.14-pynitrokey-0.15.0-dist \
  /nix/store/pxkjmpqkmjzz3wval7qngy2agckjcbk3-python3.14-pynitrokey-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pynitrokey
- python313Packages.pynitrokey
- pynitrokey

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- pynitrokey
- python314Packages.pynitrokey
- python313Packages.pynitrokey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- pynitrokey
- python313Packages.pynitrokey
- python314Packages.pynitrokey
