From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] opensc: fix CVE-2026-10275
Date: Sun, 07 Jun 2026 23:45:35 +0000
Message-ID: <527537.c4644458865@nixpkgs.nixlore.dev>
In-Reply-To: <527537@nixpkgs.nixlore.dev>
References: <527537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527537#issuecomment-4644458865
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527537`
Commit: `778be54e6d8fa0a46a18be85f36a83cb8149fc6f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rng-tools

  :white_check_mark: 25 packages built:

- chrome-token-signing
- gnome-secrets
- hw-probe
- jsign
- libdigidocpp
- libdigidocpp.bin
- libdigidocpp.dev
- libdigidocpp.lib
- omnissa-horizon-client
- opensc
- pkcs11-provider
- qdigidoc
- step-kms-plugin
- tpm2-pkcs11
- tpm2-pkcs11-abrmd
- tpm2-pkcs11-abrmd.bin
- tpm2-pkcs11-abrmd.dev
- tpm2-pkcs11-esapi
- tpm2-pkcs11-esapi.bin
- tpm2-pkcs11-esapi.dev
- tpm2-pkcs11-fapi
- tpm2-pkcs11-fapi.bin
- tpm2-pkcs11-fapi.dev
- tpm2-pkcs11.bin
- tpm2-pkcs11.dev

---

Error logs: `x86_64-linux`

rng-tools
<pre># TOTAL: 3
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to Neil Horman &lt;nhorman@tuxdriver.com&gt;,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:529: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/build/source/tests&#x27;
make[2]: *** [Makefile:664: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/build/source/tests&#x27;
make[1]: *** [Makefile:751: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source/tests&#x27;
make: *** [Makefile:1035: check-recursive] Error 1</pre>
