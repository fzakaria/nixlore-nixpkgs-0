From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: 0.4.2 -> 0.5.0
Date: Fri, 06 Nov 2026 04:50:41 +0000
Message-ID: <582543.c6677204685@nixpkgs.nixlore.dev>
In-Reply-To: <582543@nixpkgs.nixlore.dev>
References: <582543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582543#issuecomment-6677204685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582543`
Commit: [`ef9e31d5085ff508272c890b53c82eba750b203c`](https://github.com/NixOS/nixpkgs/commit/ef9e31d5085ff508272c890b53c82eba750b203c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef9e31d5085ff508272c890b53c82eba750b203c..pull/582543/head))
Merge: [`ad22c2392bbde1eaedf7bc765d8da1ee58bc745b`](https://github.com/NixOS/nixpkgs/commit/ad22c2392bbde1eaedf7bc765d8da1ee58bc745b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42163394166/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysr1p9cmcnkg0mpygh6lffmm6szwwylk-tirith-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7nk9fc96d9g5p5x9xc194rbna9cvbmg-tirith-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1zn9ns97ijff00f2x5jxv3ar3hn8nib-tirith-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tirith

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tirith

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tirith
