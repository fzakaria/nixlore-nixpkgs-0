From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Mon, 28 Sep 2026 09:36:01 +0000
Message-ID: <567242.c5867309775@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5867309775
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`07f3572861eb320341db0c16996f733fd486e8b2`](https://github.com/NixOS/nixpkgs/commit/07f3572861eb320341db0c16996f733fd486e8b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07f3572861eb320341db0c16996f733fd486e8b2..pull/567242/head))
Merge: [`a6d5e55a3f8b96ac2f91f52843638dd19833640d`](https://github.com/NixOS/nixpkgs/commit/a6d5e55a3f8b96ac2f91f52843638dd19833640d)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36401365867

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/88pnvidp48g27alilr3a5f1ybcqlz7m1-vm-test-run-paperclip \
  /nix/store/17bwp0s0d3gi3d7aqpfq0rc21zlmvdsr-paperclip-0.3.1-unstable-2026-09-28
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip
