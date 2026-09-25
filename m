From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Fri, 25 Sep 2026 08:32:33 +0000
Message-ID: <565068.c5829404319@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5829404319
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 565068 --additional-package typedb.tests.version --additional-package typedb-console.tests.version`
Commit: [`66d42893ca51631cfb6443d2a2b57776e9b47c2a`](https://github.com/NixOS/nixpkgs/commit/66d42893ca51631cfb6443d2a2b57776e9b47c2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66d42893ca51631cfb6443d2a2b57776e9b47c2a..pull/565068/head))
Merge: [`46fa4e0c7e09fb45ffc812581a742ed32988267a`](https://github.com/NixOS/nixpkgs/commit/46fa4e0c7e09fb45ffc812581a742ed32988267a)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36111020080

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-565068-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/brl99f49r520lp3hvpzj7qhkgx2nhbiv-typedb-3.13.0 \
  /nix/store/kl02q5v6qqfd9wapzchgsmdi623jfspz-typedb-console-3.13.0 \
  /nix/store/2hncpkm83xwap3nxrb30sfd34jbl91pi-typedb-console-3.13.0-test-version \
  /nix/store/d2ps4x8zgnzqkfb9s9prfmx4nvd3m6vl-typedb-3.13.0-test-version
```
---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- typedb
- typedb-console
- typedb-console.tests.version
- typedb.tests.version
