From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tshark: 4.6.7 -> 4.6.8
Date: Thu, 13 Aug 2026 06:11:37 +0000
Message-ID: <552131.c5276629777@nixpkgs.nixlore.dev>
In-Reply-To: <552131@nixpkgs.nixlore.dev>
References: <552131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552131#issuecomment-5276629777
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552131`
Commit: `60e9dc59f5b5738e09647cd9b8f54cc63b8fff19`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- credslayer
- qtwirediff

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
- tshark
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
