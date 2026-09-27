From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sun, 27 Sep 2026 11:49:51 +0000
Message-ID: <567242.c5855564555@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5855564555
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`087818ad6ad2acf8e89269545dbef118868d92fa`](https://github.com/NixOS/nixpkgs/commit/087818ad6ad2acf8e89269545dbef118868d92fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/087818ad6ad2acf8e89269545dbef118868d92fa..pull/567242/head))
Merge: [`2701ebc80df3f26c3a9029300df1c2d012b23a22`](https://github.com/NixOS/nixpkgs/commit/2701ebc80df3f26c3a9029300df1c2d012b23a22)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36315304126

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/59s6vkyaz4s40b76w7avkigdgyb5yb6r-vm-test-run-paperclip \
  /nix/store/2rf8lga86449iqaf4qhyfj4lship7yqn-paperclip-0.3.1-unstable-2026-09-27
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
