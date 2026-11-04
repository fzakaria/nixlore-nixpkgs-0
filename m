From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipekit: 6.65.5 -> 8.6.1
Date: Wed, 04 Nov 2026 08:16:38 +0000
Message-ID: <530202.c6626056222@nixpkgs.nixlore.dev>
In-Reply-To: <530202@nixpkgs.nixlore.dev>
References: <530202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530202#issuecomment-6626056222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 530202`
Commit: [`bcc8bf0d639c95597475597a049f2e8a599bb623`](https://github.com/NixOS/nixpkgs/commit/bcc8bf0d639c95597475597a049f2e8a599bb623) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcc8bf0d639c95597475597a049f2e8a599bb623..pull/530202/head))
Merge: [`85014829c2188fac46c200dfd79c8cc4fffc8787`](https://github.com/NixOS/nixpkgs/commit/85014829c2188fac46c200dfd79c8cc4fffc8787)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798013529/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfdwsmks0nlj902kqrddmb4yh4ghsnfs-pipekit-8.5.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pipekit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pipekit
