From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark{,-cli}: 4.6.5 -> 4.6.6
Date: Thu, 28 May 2026 22:09:11 +0000
Message-ID: <525326.r4385140996@nixpkgs.nixlore.dev>
In-Reply-To: <525326@nixpkgs.nixlore.dev>
References: <525326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525326#pullrequestreview-4385140996
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, everything seems fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525326`
Commit: `1c88add0ef81da90c7e773ffb1ddbab4d0493e98`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- compactor

  :white_check_mark: 14 packages built:

- dbmonster
- ghost
- hfinger
- ostinato
- python313Packages.dissect-cobaltstrike
- python313Packages.manuf
- python313Packages.pex-entysec
- python313Packages.pyshark
- python314Packages.manuf
- python314Packages.pex-entysec
- termshark
- tshark (wireshark-cli)
- wifite2
- wireshark

---

compactor
<pre># TOTAL: 30
# PASS:  29
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
Some test(s) failed.  Please report this to sara@sinodun.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:2479: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/build/source&#x27;
make[2]: *** [Makefile:2614: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:3035: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:3038: check] Error 2</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
