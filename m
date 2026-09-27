From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.pgroonga: 4.0.5 -> 4.0.9
Date: Sun, 27 Sep 2026 12:03:13 +0000
Message-ID: <566413.r5330203885@nixpkgs.nixlore.dev>
In-Reply-To: <566413@nixpkgs.nixlore.dev>
References: <566413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566413#pullrequestreview-5330203885
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566413 --additional-package postgresql16Packages.pgroonga.tests --additional-package postgresql19Packages.pgroonga.tests --additional-package postgresql15Packages.pgroonga.tests --additional-package postgresql17Packages.pgroonga.tests --additional-package postgresql18Packages.pgroonga.tests --additional-package postgresql14Packages.pgroonga.tests`
Commit: `38220de882e5a401ed385ae76ee916db1b97de33`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- groonga
- postgresql14Packages.pgroonga
- postgresql14Packages.pgroonga.tests.regression
- postgresql15Packages.pgroonga
- postgresql15Packages.pgroonga.tests.regression
- postgresql16Packages.pgroonga
- postgresql16Packages.pgroonga.tests.regression
- postgresql17Packages.pgroonga
- postgresql17Packages.pgroonga.tests.regression
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql18Packages.pgroonga.tests.regression
- postgresql19Packages.pgroonga
- postgresql19Packages.pgroonga.tests.regression

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- groonga
- postgresql14Packages.pgroonga
- postgresql14Packages.pgroonga.tests.regression
- postgresql15Packages.pgroonga
- postgresql15Packages.pgroonga.tests.regression
- postgresql16Packages.pgroonga
- postgresql16Packages.pgroonga.tests.regression
- postgresql17Packages.pgroonga
- postgresql17Packages.pgroonga.tests.regression
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql18Packages.pgroonga.tests.regression
- postgresql19Packages.pgroonga
- postgresql19Packages.pgroonga.tests.regression

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql14Packages.pgroonga.tests.regression

  :white_check_mark: 12 packages built:

- groonga
- postgresql14Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql15Packages.pgroonga.tests.regression
- postgresql16Packages.pgroonga
- postgresql16Packages.pgroonga.tests.regression
- postgresql17Packages.pgroonga
- postgresql17Packages.pgroonga.tests.regression
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql18Packages.pgroonga.tests.regression
- postgresql19Packages.pgroonga
- postgresql19Packages.pgroonga.tests.regression

---

postgresql14Packages.pgroonga.tests.regression
<pre>test variable/enable-row-level-security/seqscan ... ok           36 ms
test variable/force-match-escalation/on ... ok           32 ms
test variable/libgroonga-version/unsettable ... ok           27 ms
test variable/lock-timeout/valid  ... ok           27 ms
test variable/log-level/invalid   ... ok           27 ms
test variable/log-level/valid     ... ok           27 ms
test variable/log-path/valid      ... ok           27 ms
test variable/log-type/valid      ... ok           27 ms
test variable/match-escalation-threshold/valid ... ok           27 ms
test variable/query-log-path/valid ... ok           27 ms
============== shutting down postmaster               ==============

=========================
 2 of 1606 tests failed.
=========================

The differences that caused some tests to fail can be viewed in the
file &quot;/nix/var/nix/builds/nix-47633-1408751872/source/regression.diffs&quot;.  A copy of the test summary that you see
above is saved in the file &quot;/nix/var/nix/builds/nix-47633-1408751872/source/regression.out&quot;.
</pre>

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
