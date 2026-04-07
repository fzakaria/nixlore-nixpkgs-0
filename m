From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.26.1 -> 0.27.1
Date: Tue, 07 Apr 2026 04:43:35 +0000
Message-ID: <505568.c4196503743@nixpkgs.nixlore.dev>
In-Reply-To: <505568@nixpkgs.nixlore.dev>
References: <505568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505568#issuecomment-4196503743
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505568`
Commit: [`0553a6c60ccc5eb74ae67f3a69e7dc3bad648cca`](https://github.com/NixOS/nixpkgs/commit/0553a6c60ccc5eb74ae67f3a69e7dc3bad648cca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0553a6c60ccc5eb74ae67f3a69e7dc3bad648cca..pull/505568/head))
Merge: [`633d78a6a349f7439e75cf268c872288384acfbf`](https://github.com/NixOS/nixpkgs/commit/633d78a6a349f7439e75cf268c872288384acfbf)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/24063957954

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rng-tools

  :white_check_mark: 27 packages built:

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
- yb
- yb.dist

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

  :white_check_mark: 27 packages built:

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
- rng-tools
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
- yb
- yb.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pkcs11-provider

  :white_check_mark: 2 packages built:

- opensc
- step-kms-plugin

---

Error logs: `x86_64-darwin`

pkcs11-provider
<pre>104/108 kryoptic.nss - pkcs11-provider:cms                  SKIP            0.11s   exit status 77
[105/108] 🌕 kryoptic - pkcs11-provider:pinlock                             0s
105/108 kryoptic - pkcs11-provider:pinlock                  SKIP            0.11s   exit status 77
[106/108] 🌖 softokn - pkcs11-provider:aead                                 0s
[106/108] 🌗 softokn - pkcs11-provider:aead                                 0s
106/108 softokn - pkcs11-provider:aead                      OK              0.76s
[107/108] 🌘 kryoptic - pkcs11-provider:aead                                0s
107/108 kryoptic - pkcs11-provider:aead                     SKIP            0.11s   exit status 77
[108/108] 🌑 kryoptic.nss - pkcs11-provider:aead                            0s
108/108 kryoptic.nss - pkcs11-provider:aead                 SKIP            0.11s   exit status 77

Summary of Failures:

 88/108 softhsm - pkcs11-provider:tls              FAIL           10.99s   exit status 1

Ok:                49
Fail:              1
Skipped:           58

Full log written to /nix/build/nix-32329-3699654597/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- opensc
- pkcs11-provider
- step-kms-plugin
