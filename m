From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pies: 1.8 -> 1.9
Date: Sat, 07 Mar 2026 11:15:37 +0000
Message-ID: <497143.c4016274383@nixpkgs.nixlore.dev>
In-Reply-To: <497143@nixpkgs.nixlore.dev>
References: <497143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497143#issuecomment-4016274383
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, thanks for the contribution. Sadly the package doesn't currently seem to build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497143`
Commit: `2e1e677f637864406024374102bad6b9f5913b50`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pies

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

pies
<pre>ERROR: All 51 tests were run,
1 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send `tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bug-pies@gnu.org&gt;
   Subject: [GNU pies 1.9] testsuite: 19 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below `tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:1903: check-local] Error 1
make[2]: Leaving directory &#x27;/build/pies-1.9/tests&#x27;
make[1]: *** [Makefile:1744: check-am] Error 2
make[1]: Leaving directory &#x27;/build/pies-1.9/tests&#x27;
make: *** [Makefile:1573: check-recursive] Error 1</pre>
