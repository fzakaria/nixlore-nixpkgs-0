From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Mon, 05 Oct 2026 00:18:08 +0000
Message-ID: <567242.c5985970787@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5985970787
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --package paperclip --package nixosTests.paperclip`
Commit: [`921ffc6b6ef3e56a58751007ad1c7dfa598f2e1b`](https://github.com/NixOS/nixpkgs/commit/921ffc6b6ef3e56a58751007ad1c7dfa598f2e1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/921ffc6b6ef3e56a58751007ad1c7dfa598f2e1b..pull/567242/head))
Merge: [`309eeb3472035f5947570864de281a3e24e91fe2`](https://github.com/NixOS/nixpkgs/commit/309eeb3472035f5947570864de281a3e24e91fe2)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37243654517

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/0w3ycmp0im40lhx2k0zjgsj6hbr20z2l-vm-test-run-paperclip \
  /nix/store/ikqi0jb6ac86504lyv7vw9jdmrnq59k3-paperclip-0.3.1-unstable-2026-10-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- paperclip
