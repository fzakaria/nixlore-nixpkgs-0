From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sun, 27 Sep 2026 08:59:05 +0000
Message-ID: <567242.c5854436531@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5854436531
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`ebbe656e2684669a56828e50b4163e03f3c64b6f`](https://github.com/NixOS/nixpkgs/commit/ebbe656e2684669a56828e50b4163e03f3c64b6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebbe656e2684669a56828e50b4163e03f3c64b6f..pull/567242/head))
Merge: [`ec7f9525416fc8eeabacdfc5a78ce9dd89cdf7d0`](https://github.com/NixOS/nixpkgs/commit/ec7f9525416fc8eeabacdfc5a78ce9dd89cdf7d0)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36306368223

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/9z08kk9rjma1dnbfnhi0fgfjkajp8n4n-vm-test-run-paperclip \
  /nix/store/3ad3022lbh5ivimjg4l2dhy04a2ipzs6-paperclip-0.3.1-unstable-2026-09-27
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
