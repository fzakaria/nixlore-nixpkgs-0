From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflas-ffpack, macaulay2: build with Accelerate on darwin
Date: Tue, 19 May 2026 23:53:56 +0000
Message-ID: <521859.c4493183285@nixpkgs.nixlore.dev>
In-Reply-To: <521859@nixpkgs.nixlore.dev>
References: <521859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521859#issuecomment-4493183285
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#521859](https://github.com/NixOS/nixpkgs/pull/521859)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521859`
Commit: [`074badeb88a4c3015c9994b478b9e75d1cf4d2bf`](https://github.com/NixOS/nixpkgs/commit/074badeb88a4c3015c9994b478b9e75d1cf4d2bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/074badeb88a4c3015c9994b478b9e75d1cf4d2bf..pull/521859/head))
Merge: [`04577b72c42d1b1ad66180e46f2f29e5edfc8f85`](https://github.com/NixOS/nixpkgs/commit/04577b72c42d1b1ad66180e46f2f29e5edfc8f85)

Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/26115878478

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- fflas-ffpack
- linbox
- macaulay2

---

Error logs: `x86_64-darwin`

fflas-ffpack
<pre># SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to ffpack-devel@googlegroups.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:1491: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-4308-1183781045/source/tests&#x27;
make[3]: *** [Makefile:1626: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-4308-1183781045/source/tests&#x27;
make[2]: *** [Makefile:2017: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-4308-1183781045/source/tests&#x27;
make[1]: *** [Makefile:1384: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4308-1183781045/source/tests&#x27;
make: *** [Makefile:575: check-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 3 packages built:

- fflas-ffpack
- linbox
- macaulay2
