From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ovn: enable tests
Date: Fri, 12 Sep 2025 03:31:19 +0000
Message-ID: <442257.c3283521675@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257#issuecomment-3283521675
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442257 --package pkgsStatic.ovn`
Commit: `d78e42babf1fb9df0d86244047fcf1fcb4976c89`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsStatic.ovn

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pkgsStatic.ovn

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsStatic.ovn

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsStatic.ovn

---

Error logs: `x86_64-linux`

pkgsStatic.ovn
<pre>ERROR: 1 test was run,
1 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [ovn 25.09.0] testsuite: 937 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:4067: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:3213: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:3215: check] Error 2</pre>

---

Error logs: `aarch64-linux`

pkgsStatic.ovn
<pre>ERROR: All 4 tests were run,
1 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [ovn 25.09.0] testsuite: 937 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:4067: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:3213: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:3215: check] Error 2</pre>
