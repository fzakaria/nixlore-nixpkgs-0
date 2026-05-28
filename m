From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] wireshark{,-cli}: 4.6.5 -> 4.6.6
Date: Thu, 28 May 2026 23:12:42 +0000
Message-ID: <525373.r4385414618@nixpkgs.nixlore.dev>
In-Reply-To: <525373@nixpkgs.nixlore.dev>
References: <525373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525373#pullrequestreview-4385414618
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Functional tests look good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525373`
Commit: `dc09c1655c053e7263e74609f37b7bda6cb09ede`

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
