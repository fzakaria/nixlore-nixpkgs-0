From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] cups: 2.4.19 -> 2.4.20
Date: Fri, 13 Nov 2026 13:16:01 +0000
Message-ID: <586508.c6854041711@nixpkgs.nixlore.dev>
In-Reply-To: <586508@nixpkgs.nixlore.dev>
References: <586508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586508#issuecomment-6854041711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586508 --package cups.tests --package bind --package cups --package cups-filters`
Commit: `dcb48080d2d7e2039db5f4a7415967d84842947c`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- bind
- cups.tests.cups-pdf
- cups.tests.printing-service
- cups.tests.printing-service-notcp
- cups.tests.printing-socket
- cups.tests.printing-socket-notcp

  :white_check_mark: 2 packages built:

- cups
- cups-filters

---

bind
<pre># FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/dns/test-suite.log for debugging.
Some test(s) failed.  Please report this to https://gitlab.isc.org/isc-projects/bind9/-/issues/new?issuable_template=Bug,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[5]: *** [Makefile:1522: test-suite.log] Error 1
make[5]: Leaving directory &#x27;/build/bind-9.20.30/tests/dns&#x27;
make[4]: *** [Makefile:1657: check-TESTS] Error 2
make[4]: Leaving directory &#x27;/build/bind-9.20.30/tests/dns&#x27;
make[3]: *** [Makefile:2016: check-am] Error 2
make[3]: Leaving directory &#x27;/build/bind-9.20.30/tests/dns&#x27;
make[2]: *** [Makefile:2018: check] Error 2
make[2]: Leaving directory &#x27;/build/bind-9.20.30/tests/dns&#x27;
make[1]: *** [Makefile:526: unit-recursive] Error 1
make[1]: Leaving directory &#x27;/build/bind-9.20.30/tests&#x27;
make: *** [Makefile:636: unit-recursive] Error 1</pre>
