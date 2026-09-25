From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sonarr: add local PostgreSQL provisioning
Date: Fri, 25 Sep 2026 08:40:50 +0000
Message-ID: <542948.c5829505957@nixpkgs.nixlore.dev>
In-Reply-To: <542948@nixpkgs.nixlore.dev>
References: <542948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542948#issuecomment-5829505957
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542948 --additional-package nixosTests.sonarr`
Commit: [`ea8abc3fa36e3c68ea0f6c3fc285073c7fd88c26`](https://github.com/NixOS/nixpkgs/commit/ea8abc3fa36e3c68ea0f6c3fc285073c7fd88c26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea8abc3fa36e3c68ea0f6c3fc285073c7fd88c26..pull/542948/head))
Merge: [`af8fbe1b62e4dc77308fbb60dd61ff7faaee9a19`](https://github.com/NixOS/nixpkgs/commit/af8fbe1b62e4dc77308fbb60dd61ff7faaee9a19)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113750498

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-542948-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/vayyzv864cckkwmr1hzkbd4ypmrqgzzg-vm-test-run-sonarr
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.sonarr

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.sonarr
