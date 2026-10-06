From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 06 Oct 2026 18:57:47 +0000
Message-ID: <541612.c6023318682@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-6023318682
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 541612 --tests`
Commit: [`93518c0ad38ede30dfdda789b90dad17d12074a8`](https://github.com/NixOS/nixpkgs/commit/93518c0ad38ede30dfdda789b90dad17d12074a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93518c0ad38ede30dfdda789b90dad17d12074a8..pull/541612/head))
Merge: [`e3e52e60227ba92e055d52cd875ac1a20840773c`](https://github.com/NixOS/nixpkgs/commit/e3e52e60227ba92e055d52cd875ac1a20840773c)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/37514113430/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 tests built:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3
:white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3
:grey_question: 2 packages not supported on this runner:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- nixpkgs-manual
- whisparr (whisparr_2)
- whisparr_3
:grey_question: 2 packages not supported on this runner:

- whisparr.tests.whisparr_2 (whisparr_2.tests.whisparr_2)
- whisparr_3.tests.whisparr_3
