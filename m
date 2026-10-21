From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grist-core: 1.7.20 -> 1.7.21
Date: Wed, 21 Oct 2026 19:53:21 +0000
Message-ID: <576730.c6325149326@nixpkgs.nixlore.dev>
In-Reply-To: <576730@nixpkgs.nixlore.dev>
References: <576730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576730#issuecomment-6325149326
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 576730`
Commit: [`fe1eb06e26bc9e10dff65b86d5bfdedf84a414c5`](https://github.com/NixOS/nixpkgs/commit/fe1eb06e26bc9e10dff65b86d5bfdedf84a414c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe1eb06e26bc9e10dff65b86d5bfdedf84a414c5..pull/576730/head))
Merge: [`9a68554ddfa6cde728b943d41f5c5516fdca98ee`](https://github.com/NixOS/nixpkgs/commit/9a68554ddfa6cde728b943d41f5c5516fdca98ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39662751137/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpwrv8f7ans4wpzwr3mghzqh2l6myai0-grist-core-1.7.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mq79j87cqs7vrb5wjgwbidmw44k7nzm0-grist-core-1.7.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grist-core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grist-core

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
