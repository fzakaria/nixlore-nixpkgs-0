From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 03 Oct 2026 13:15:34 +0000
Message-ID: <567242.c5969522826@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5969522826
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`387b928b11e5379b49fe3dcbaf3fd3cbb8fc0833`](https://github.com/NixOS/nixpkgs/commit/387b928b11e5379b49fe3dcbaf3fd3cbb8fc0833) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/387b928b11e5379b49fe3dcbaf3fd3cbb8fc0833..pull/567242/head))
Merge: [`890db8d3143ec5ace31b786c01d2df882ca3ec63`](https://github.com/NixOS/nixpkgs/commit/890db8d3143ec5ace31b786c01d2df882ca3ec63)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37123651738

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/i88k2cds7rv07d1gn1znwz4dbfcjp6qp-vm-test-run-paperclip \
  /nix/store/x1awkshz0j2m0vjwff38ixmm49m3jikv-paperclip-0.3.1-unstable-2026-10-03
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
