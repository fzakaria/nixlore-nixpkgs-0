From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcron: 1.2.1 -> 1.2.3
Date: Wed, 22 Jul 2026 22:56:52 +0000
Message-ID: <543593.c5052455342@nixpkgs.nixlore.dev>
In-Reply-To: <543593@nixpkgs.nixlore.dev>
References: <543593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543593#issuecomment-5052455342
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543593`
Commit: `433f89b70828da5c4a12f9fd5873510ca0d14b8e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mcron

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mcron

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mcron

---

mcron
<pre>PASS: tests/job-specifier.scm - job: string action
PASS: tests/job-specifier.scm - job: user name
PASS: tests/utils.scm - mcron-error: exit code
PASS: tests/utils.scm - mcron-error: output
PASS: tests/utils.scm - mcron-error: output no-exit
PASS: tests/utils.scm - mcron-error: only stderr
PASS: tests/utils.scm - show-version
PASS: tests/utils.scm - show-package-information
PASS: tests/utils.scm - get-user: uid
PASS: tests/utils.scm - get-user: name
PASS: tests/utils.scm - get-user: passwd entry
PASS: tests/utils.scm - get-user: invalid uid
PASS: tests/utils.scm - get-user: invalid spec
PASS: tests/vixie-specification.scm - User schedule has exactly 2 matching jobs
PASS: tests/vixie-specification.scm - Job environment matches configuration
make[2]: *** [Makefile:1574: tests/vixie-specification.log] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-97507-3372936101/mcron-1.2.3&#x27;
make[1]: *** [Makefile:1556: check-TESTS] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-97507-3372936101/mcron-1.2.3&#x27;
make: *** [Makefile:1777: check-am] Error 2</pre>
