From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Sat, 31 Jan 2026 11:46:58 +0000
Message-ID: <482629.c3828216070@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3828216070
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482629`
Commit: `6a42441029b95e4e7b58326dc9af04ad57c80e09`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 1 package built:

- abc-verifier

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 1 package built:

- abc-verifier

---

Error logs: `aarch64-darwin`

acl2
<pre>   | ******** FAILED ********
   | ; (EV-REC *RETURN-LAST-ARG3* ...) took
   | ; 89.05 seconds realtime, 0.46 seconds runtime
   | ; (137,831,504 bytes allocated).
   | ACL2 !&gt;Bye.
   | Exit code from ACL2 is 0
   | date.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/oslib/tests/date.lisp

make: *** [/nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/build/make_cert:116: oslib/tests/date.cert] Error 1
make: *** Attente des tâches non terminées....
Making /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/projects/apply/report.cert on 31-Jan-2026 00:29:47.444
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/projects/apply/prog-mode-tests-book.cert (1.138s) at 31-Jan-2026 00:29:48.545
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/projects/apply/report.cert (1.463s) at 31-Jan-2026 00:29:48.915
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/models/jvm/m1/tmi-reductions.cert (94.319s) at 31-Jan-2026 00:29:48.964
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/projects/apply/loop-tests.cert (3.268s) at 31-Jan-2026 00:29:50.192
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/parsers/earley/grammar-reader.cert (93.037s) at 31-Jan-2026 00:29:51.102
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/kestrel/crypto/salsa/salsa20-tests.cert (130.621s) at 31-Jan-2026 00:30:19.933
Built /nix/store/65b41m684sbj8mg5fag1y1z3nfnyjkgp-acl2-8.6/share/acl2/books/system/fmt-support.cert (1852.015s) at 31-Jan-2026 00:56:55.090</pre>
