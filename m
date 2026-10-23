From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddy: 3.7.1 -> 3.9
Date: Fri, 23 Oct 2026 07:38:39 +0000
Message-ID: <555085.c6359977614@nixpkgs.nixlore.dev>
In-Reply-To: <555085@nixpkgs.nixlore.dev>
References: <555085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555085#issuecomment-6359977614
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555085`
Commit: [`2f74ef68816a7d44e8b1dfeff1a9d92517190ff5`](https://github.com/NixOS/nixpkgs/commit/2f74ef68816a7d44e8b1dfeff1a9d92517190ff5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f74ef68816a7d44e8b1dfeff1a9d92517190ff5..pull/555085/head))
Merge: [`4f9bb8cf676a1a37285545d446957177e05bf4fd`](https://github.com/NixOS/nixpkgs/commit/4f9bb8cf676a1a37285545d446957177e05bf4fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39918768685/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lb4vnvz14a6dzl0bmh9nawfwqnpa4y49-eddy-3.9 \
  /nix/store/lwwvb5kab19xia5kfnyq19vhyyayn6j8-eddy-3.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crpyk09cfqn9rpkdilx7x6whmq1g6dml-eddy-3.9-dist \
  /nix/store/9z020a1lfvrvk07d1xzzz0nrpd0xrnb6-eddy-3.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eddy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eddy

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
