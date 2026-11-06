From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vit: 2.3.4 -> 2.3.5
Date: Fri, 06 Nov 2026 02:17:53 +0000
Message-ID: <583521.c6675079326@nixpkgs.nixlore.dev>
In-Reply-To: <583521@nixpkgs.nixlore.dev>
References: <583521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583521#issuecomment-6675079326
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583521`
Commit: [`2b2d9083b49472e491a0163cb7544d0ec1562ace`](https://github.com/NixOS/nixpkgs/commit/2b2d9083b49472e491a0163cb7544d0ec1562ace) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b2d9083b49472e491a0163cb7544d0ec1562ace..pull/583521/head))
Merge: [`0fd32f98ff136b7e6eaa5bc7cae1dedd6ff3612d`](https://github.com/NixOS/nixpkgs/commit/0fd32f98ff136b7e6eaa5bc7cae1dedd6ff3612d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42147550746/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx9jf7zmjlkyxnlxgkzckkz9fdgxfcvs-vit-2.3.5 \
  /nix/store/9frn3vybdvp3zbzrzfrf0j8cnyw1qsdm-vit-2.3.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/md8mx1aj6q7s3lk2kznik6gmv9kgal2s-vit-2.3.5 \
  /nix/store/azzb06grqi2fmajzf7a0avwbg4ygjsh6-vit-2.3.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9kzrf6g45fnxfaawipgi60pfy2ii44y-vit-2.3.5 \
  /nix/store/ib341ss5msgl8354dxnkwpkx0pzhw4ac-vit-2.3.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vit
