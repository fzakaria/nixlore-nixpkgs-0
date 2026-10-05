From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Mon, 05 Oct 2026 23:35:04 +0000
Message-ID: <541612.c6005518050@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-6005518050
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05a4e6e`](https://github.com/Defelo/nixpkgs-review-gha/commit/05a4e6e907ce02de573db6baa593b7f95a0a7deb))

Command: `nixpkgs-review pr 541612 --tests`
Commit: [`c04251516e7c75d0b725fb3594349c3595653c40`](https://github.com/NixOS/nixpkgs/commit/c04251516e7c75d0b725fb3594349c3595653c40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c04251516e7c75d0b725fb3594349c3595653c40..pull/541612/head))
Merge: [`2cc52ac0baa5726948d9cc53bbe52addf3664774`](https://github.com/NixOS/nixpkgs/commit/2cc52ac0baa5726948d9cc53bbe52addf3664774)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/37388263876/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- whisparr_3
- whisparr_3.tests.whisparr_3

  :white_check_mark: 2 tests built:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

  :white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3
- whisparr_3.tests.whisparr_3

  :white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
