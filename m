From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: use --cross-compile-prefix to skip strerror tests
Date: Wed, 29 Oct 2025 02:03:37 +0000
Message-ID: <451454.c3459325340@nixpkgs.nixlore.dev>
In-Reply-To: <451454@nixpkgs.nixlore.dev>
References: <451454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451454#issuecomment-3459325340
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451454 --additional-package pkgsMusl.openssl --additional-package pkgsStatic.openssl`
Commit: `c2e5ce46296c5ffd7d0342d9353f853e337ec7bf`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 14 packages built:

- pkgsMusl.openssl
- pkgsMusl.openssl.bin
- pkgsMusl.openssl.debug
- pkgsMusl.openssl.dev
- pkgsMusl.openssl.doc
- pkgsMusl.openssl.man
- pkgsStatic.openssl
- pkgsStatic.openssl.bin
- pkgsStatic.openssl.debug
- pkgsStatic.openssl.dev
- pkgsStatic.openssl.doc
- pkgsStatic.openssl.etc
- pkgsStatic.openssl.man
- tests.cross.mbuffer

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- pkgsMusl.openssl
- pkgsMusl.openssl.bin
- pkgsMusl.openssl.debug
- pkgsMusl.openssl.dev
- pkgsMusl.openssl.doc
- pkgsMusl.openssl.man

  :white_check_mark: 7 packages built:

- pkgsStatic.openssl
- pkgsStatic.openssl.bin
- pkgsStatic.openssl.debug
- pkgsStatic.openssl.dev
- pkgsStatic.openssl.doc
- pkgsStatic.openssl.etc
- pkgsStatic.openssl.man

---

Error logs: `aarch64-linux`

pkgsMusl.openssl
<pre>ok
99-test_fuzz_x509.t ......................
# The results of this test will end up in test-runs/test_fuzz_x509
1..2
ok 1 - require &#x27;../../test/recipes/fuzz.pl&#x27;;
ok 2 # skip No directory ../../fuzz/corpora/x509
ok

Test Summary Report
-------------------
90-test_threads.t                      (Wstat: 256 (exited 1) Tests: 3 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=350, Tests=4503, 924 wallclock secs (13.06 usr  3.66 sys + 717.14 cusr 247.88 csys = 981.74 CPU)
Result: FAIL
make[2]: *** [Makefile:4105: run_tests] Error 1
make[2]: Leaving directory &#x27;/build/openssl-3.6.0&#x27;
make[1]: *** [Makefile:4102: _tests] Error 2
make[1]: Leaving directory &#x27;/build/openssl-3.6.0&#x27;
make: *** [Makefile:4100: tests] Error 2</pre>
