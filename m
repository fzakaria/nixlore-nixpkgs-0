From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CryptOpenSSLRSA: 0.35 -> 0.41
Date: Sat, 11 Jul 2026 20:03:16 +0000
Message-ID: <540832.c4948575790@nixpkgs.nixlore.dev>
In-Reply-To: <540832@nixpkgs.nixlore.dev>
References: <540832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540832#issuecomment-4948575790
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540832`
Commit: `bc827d48db3308260bd891610dad7eeb4a66109f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- perlPackages.MojoSAML (perl5Packages.MojoSAML)

  :white_check_mark: 11 packages built:

- almanah
- dkimproxy
- evolution
- evolution-ews
- evolutionWithPlugins
- imapsync
- monkeysphere
- perlPackages.CryptOpenSSLRSA (perl5Packages.CryptOpenSSLRSA)
- perlPackages.MailDKIM (perl5Packages.MailDKIM)
- spamassassin
- sympa

---
### `aarch64-linux`

  :x: 1 package failed to build:

- perlPackages.MojoSAML (perl5Packages.MojoSAML)

  :white_check_mark: 11 packages built:

- almanah
- dkimproxy
- evolution
- evolution-ews
- evolutionWithPlugins
- imapsync
- monkeysphere
- perlPackages.CryptOpenSSLRSA (perl5Packages.CryptOpenSSLRSA)
- perlPackages.MailDKIM (perl5Packages.MailDKIM)
- spamassassin
- sympa

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- perlPackages.MojoSAML (perl5Packages.MojoSAML)
- spamassassin

  :white_check_mark: 5 packages built:

- dkimproxy
- imapsync
- perlPackages.CryptOpenSSLRSA (perl5Packages.CryptOpenSSLRSA)
- perlPackages.MailDKIM (perl5Packages.MailDKIM)
- sympa

---

perlPackages.MojoSAML
<pre>t/00-use.t .. ok
t/xmlsig.t .. Signature does not verify at t/xmlsig.t line 12.

    #   Failed test &#x27;sample request verifies itself&#x27;
    #   at t/xmlsig.t line 12.
    # Looks like you failed 1 test of 2.
t/xmlsig.t .. 1/?
#   Failed test &#x27;existing document&#x27;
#   at t/xmlsig.t line 13.
# Looks like you failed 1 test of 2.
t/xmlsig.t .. Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/2 subtests

Test Summary Report
-------------------
t/xmlsig.t (Wstat: 256 (exited 1) Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=2, Tests=3,  0 wallclock secs ( 0.01 usr  0.01 sys +  0.18 cusr  0.04 csys =  0.24 CPU)
Result: FAIL</pre>

---

perlPackages.MojoSAML
<pre>t/00-use.t .. ok
t/xmlsig.t .. Signature does not verify at t/xmlsig.t line 12.

    #   Failed test &#x27;sample request verifies itself&#x27;
    #   at t/xmlsig.t line 12.
    # Looks like you failed 1 test of 2.
t/xmlsig.t .. 1/?
#   Failed test &#x27;existing document&#x27;
#   at t/xmlsig.t line 13.
# Looks like you failed 1 test of 2.
t/xmlsig.t .. Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/2 subtests

Test Summary Report
-------------------
t/xmlsig.t (Wstat: 256 (exited 1) Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=2, Tests=3,  0 wallclock secs ( 0.03 usr  0.00 sys +  0.38 cusr  0.13 csys =  0.54 CPU)
Result: FAIL</pre>

---

perlPackages.MojoSAML
<pre>t/00-use.t .. ok
t/xmlsig.t .. Signature does not verify at t/xmlsig.t line 12.

    #   Failed test &#x27;sample request verifies itself&#x27;
    #   at t/xmlsig.t line 12.
    # Looks like you failed 1 test of 2.
t/xmlsig.t .. 1/?
#   Failed test &#x27;existing document&#x27;
#   at t/xmlsig.t line 13.
# Looks like you failed 1 test of 2.
t/xmlsig.t .. Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/2 subtests

Test Summary Report
-------------------
t/xmlsig.t (Wstat: 256 (exited 1) Tests: 2 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=2, Tests=3,  2 wallclock secs ( 0.01 usr  0.01 sys +  0.16 cusr  0.05 csys =  0.23 CPU)
Result: FAIL</pre>

spamassassin
<pre>  Non-zero exit status: 2
t/spamd_sql_prefs.t             (Wstat: 2816 (exited 11) Tests: 32 Failed: 11)
  Failed tests:  8, 10-12, 16-17, 23-25, 29, 31
  Non-zero exit status: 11
t/spamd_utf8.t                  (Wstat: 512 (exited 2) Tests: 3 Failed: 2)
  Failed tests:  2-3
  Non-zero exit status: 2
t/spamd_whitelist_leak.t        (Wstat: 1280 (exited 5) Tests: 8 Failed: 5)
  Failed tests:  1, 3-4, 6, 8
  Non-zero exit status: 5
t/spamd_welcomelist_leak.t      (Wstat: 1280 (exited 5) Tests: 8 Failed: 5)
  Failed tests:  1, 3-4, 6, 8
  Non-zero exit status: 5
t/spamd_user_rules_leak.t       (Wstat: 2048 (exited 8) Tests: 20 Failed: 8)
  Failed tests:  1, 3-6, 9, 15-16
  Non-zero exit status: 8
Files=215, Tests=3371, 1041 wallclock secs ( 1.22 usr  0.34 sys + 143.19 cusr 134.90 csys = 279.65 CPU)
Result: FAIL
Failed 34/215 test programs. 186/3371 subtests failed.
make: *** [Makefile:1518: test_dynamic] Error 8</pre>
