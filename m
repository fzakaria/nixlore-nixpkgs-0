From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atticd: add local PostgreSQL provisioning
Date: Thu, 08 Oct 2026 11:55:47 +0000
Message-ID: <542533.c6059309008@nixpkgs.nixlore.dev>
In-Reply-To: <542533@nixpkgs.nixlore.dev>
References: <542533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542533#issuecomment-6059309008
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542533 --additional-package nixosTests.atticd`
Commit: [`b4a4f5d8a322e95b291fec96f97a5d7955e7d3b6`](https://github.com/NixOS/nixpkgs/commit/b4a4f5d8a322e95b291fec96f97a5d7955e7d3b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4a4f5d8a322e95b291fec96f97a5d7955e7d3b6..pull/542533/head))
Merge: [`be46def1eec69bdcba5035c940926f8de78e0f2e`](https://github.com/NixOS/nixpkgs/commit/be46def1eec69bdcba5035c940926f8de78e0f2e)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37751192516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-542533-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/2y0kpsskn5c3sdfgyk7q8vskx8crzplr-vm-test-run-atticd
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.atticd
