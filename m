From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Thu, 22 Oct 2026 16:24:37 +0000
Message-ID: <567242.c6345746498@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6345746498
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`3794754d8fe83551e4e93e45976e87870a90b39a`](https://github.com/NixOS/nixpkgs/commit/3794754d8fe83551e4e93e45976e87870a90b39a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3794754d8fe83551e4e93e45976e87870a90b39a..pull/567242/head))
Merge: [`db744345865832e2ea7c36e966b87df39808bf80`](https://github.com/NixOS/nixpkgs/commit/db744345865832e2ea7c36e966b87df39808bf80)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/39808637524

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/m2kwkl5izjiwgncxz88jdsaknsavwf5p-vm-test-run-paperclip \
  /nix/store/mqm04jkwypvpkzqfjfck19qmc2c28xrf-paperclip-0.3.1-unstable-2026-10-22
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
