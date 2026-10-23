From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-commenter: 0.29.0 -> 0.30.0
Date: Fri, 23 Oct 2026 12:12:16 +0000
Message-ID: <552071.c6364586924@nixpkgs.nixlore.dev>
In-Reply-To: <552071@nixpkgs.nixlore.dev>
References: <552071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552071#issuecomment-6364586924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552071`
Commit: [`0e3fa67d314c73d73ed322fce5652cd224a9e468`](https://github.com/NixOS/nixpkgs/commit/0e3fa67d314c73d73ed322fce5652cd224a9e468) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e3fa67d314c73d73ed322fce5652cd224a9e468..pull/552071/head))
Merge: [`ba2cdb458b3ad55aa47223a3757a6103bcda7115`](https://github.com/NixOS/nixpkgs/commit/ba2cdb458b3ad55aa47223a3757a6103bcda7115)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39951015604/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zqlww6qqrbdxvcp4jjvrmlxaypq6anrb-github-commenter-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkkz1p9xwbr3q0c4jc6wyvd6h8jvzlva-github-commenter-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/anx0hphs56znfqg6dk32vlnri0h8pnq4-github-commenter-0.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-commenter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-commenter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-commenter
