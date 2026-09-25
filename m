From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Fri, 25 Sep 2026 08:49:55 +0000
Message-ID: <565068.c5829619784@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5829619784
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 565068 --additional-package typedb.tests.version --additional-package typedb-console.tests.version --additional-package nixosTests.typedb`
Commit: [`66d42893ca51631cfb6443d2a2b57776e9b47c2a`](https://github.com/NixOS/nixpkgs/commit/66d42893ca51631cfb6443d2a2b57776e9b47c2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66d42893ca51631cfb6443d2a2b57776e9b47c2a..pull/565068/head))
Merge: [`46fa4e0c7e09fb45ffc812581a742ed32988267a`](https://github.com/NixOS/nixpkgs/commit/46fa4e0c7e09fb45ffc812581a742ed32988267a)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36111005132

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-565068-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/5xl5g4qppd9bjjabp310jggckxz87rh8-vm-test-run-typedb \
  /nix/store/g6sydn8bigsjcbnw99x0lpg0ymvzc6c1-typedb-console-3.13.0 \
  /nix/store/4idhd3ynjgbvn681m7zp5k7xd3jvifh4-typedb-console-3.13.0-test-version \
  /nix/store/g9hwrllc0d4gqmdwyjggv674kf0jdm7x-typedb-3.13.0 \
  /nix/store/zv1yjqilixqq7gjacwqwxrahi8qyq8rd-typedb-3.13.0-test-version
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.typedb

  :white_check_mark: 4 packages built:

- typedb
- typedb-console
- typedb-console.tests.version
- typedb.tests.version
