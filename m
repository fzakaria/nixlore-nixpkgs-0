From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] opensc: 0.26.1 -> 0.27.1
Date: Wed, 08 Apr 2026 20:29:14 +0000
Message-ID: <507503.c4209415981@nixpkgs.nixlore.dev>
In-Reply-To: <507503@nixpkgs.nixlore.dev>
References: <507503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507503#issuecomment-4209415981
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#507503](https://github.com/NixOS/nixpkgs/pull/507503)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507503`
Commit: [`53c956c1ecdb0ffd6a68ddf664e8d6c693ee2e25`](https://github.com/NixOS/nixpkgs/commit/53c956c1ecdb0ffd6a68ddf664e8d6c693ee2e25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53c956c1ecdb0ffd6a68ddf664e8d6c693ee2e25..pull/507503/head))
Merge: [`d7ce0916a3617e5a1cfd07dde789caf6baa527b5`](https://github.com/NixOS/nixpkgs/commit/d7ce0916a3617e5a1cfd07dde789caf6baa527b5)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/24154806472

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

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rng-tools

  :white_check_mark: 24 packages built:

- chrome-token-signing
- gnome-secrets
- hw-probe
- jsign
- libdigidocpp
- libdigidocpp.bin
- libdigidocpp.dev
- libdigidocpp.lib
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

Error logs: `aarch64-linux`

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

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pkcs11-provider

  :white_check_mark: 2 packages built:

- opensc
- step-kms-plugin

---

Error logs: `x86_64-darwin`

pkcs11-provider
<pre>104/108 pkcs11-provider:kryoptic.nss / cms                  SKIP            0.13s   exit status 77
[105/108] 🌘 pkcs11-provider:kryoptic / pinlock                             0s
105/108 pkcs11-provider:kryoptic / pinlock                  SKIP            0.14s   exit status 77
[106/108] 🌑 pkcs11-provider:softokn / aead                                 0s
[106/108] 🌒 pkcs11-provider:softokn / aead                                 0s
106/108 pkcs11-provider:softokn / aead                      OK              0.94s
[107/108] 🌓 pkcs11-provider:kryoptic / aead                                0s
107/108 pkcs11-provider:kryoptic / aead                     SKIP            0.14s   exit status 77
[108/108] 🌔 pkcs11-provider:kryoptic.nss / aead                            0s
108/108 pkcs11-provider:kryoptic.nss / aead                 SKIP            0.14s   exit status 77

Summary of Failures:

 88/108 pkcs11-provider:softhsm / tls              FAIL           14.05s   exit status 1

Ok:                49
Fail:              1
Skipped:           58

Full log written to /nix/build/nix-4779-3265503657/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- opensc
- pkcs11-provider
- step-kms-plugin
