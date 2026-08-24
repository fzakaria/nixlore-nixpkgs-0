From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] git: fix darwin crashes when dealing with unicode filenames
Date: Mon, 24 Aug 2026 04:15:10 +0000
Message-ID: <553413.c5390642916@nixpkgs.nixlore.dev>
In-Reply-To: <553413@nixpkgs.nixlore.dev>
References: <553413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553413#issuecomment-5390642916
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553413 --package git.tests`
Commit: `22eaad7831823eead59dc6b8f0b6a2962e8f1ab5`

---
### `x86_64-linux`

  :white_check_mark: 20 tests built:

- git.tests.buildbot-integration
- git.tests.cached-prefetch-avoids-fetch
- git.tests.collect-rev
- git.tests.describe-tag
- git.tests.dumb-http-signed-tag
- git.tests.fetchTags
- git.tests.leave-git
- git.tests.prefetch-git-no-add-path
- git.tests.rootDir
- git.tests.simple
- git.tests.simple-tag
- git.tests.sparseCheckout
- git.tests.sparseCheckoutNonConeMode
- git.tests.submodule-deep
- git.tests.submodule-leave-git
- git.tests.submodule-leave-git-deep
- git.tests.submodule-revision-count
- git.tests.submodule-simple
- git.tests.withGitConfig
- git.tests.withInstallCheck

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- git.tests.withInstallCheck

  :white_check_mark: 18 tests built:

- git.tests.cached-prefetch-avoids-fetch
- git.tests.collect-rev
- git.tests.describe-tag
- git.tests.dumb-http-signed-tag
- git.tests.fetchTags
- git.tests.leave-git
- git.tests.prefetch-git-no-add-path
- git.tests.rootDir
- git.tests.simple
- git.tests.simple-tag
- git.tests.sparseCheckout
- git.tests.sparseCheckoutNonConeMode
- git.tests.submodule-deep
- git.tests.submodule-leave-git
- git.tests.submodule-leave-git-deep
- git.tests.submodule-revision-count
- git.tests.submodule-simple
- git.tests.withGitConfig

---

git.tests.withInstallCheck
<pre>t9901-git-web--browse.sh ........................... ok
unit-tests/bin/unit-tests .......................... ok
t9903-bash-prompt.sh ............................... ok

Test Summary Report
-------------------
t3900-i18n-commit.sh                             (Wstat: 256 (exited 1) Tests: 38 Failed: 3)
  Failed tests:  17, 25, 38
  Non-zero exit status: 1
t7900-maintenance.sh                             (Wstat: 256 (exited 1) Tests: 72 Failed: 1)
  Failed test:  52
  Non-zero exit status: 1
t9210-scalar.sh                                  (Wstat: 256 (exited 1) Tests: 22 Failed: 1)
  Failed test:  7
  Non-zero exit status: 1
Files=1024, Tests=28721, 1773 wallclock secs ( 4.14 usr  1.29 sys + 1088.74 cusr 1083.28 csys = 2177.45 CPU)
Result: FAIL
make[1]: *** [Makefile:78: prove] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-19444-1084394297/git-2.54.0/t&#x27;
make: *** [Makefile:3391: test] Error 2</pre>
