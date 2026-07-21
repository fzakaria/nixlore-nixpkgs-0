From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CryptOpenSSLRSA: 0.35 -> 0.41
Date: Tue, 21 Jul 2026 03:25:40 +0000
Message-ID: <540832.c5029821174@nixpkgs.nixlore.dev>
In-Reply-To: <540832@nixpkgs.nixlore.dev>
References: <540832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540832#issuecomment-5029821174
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540832`
Commit: `f2e1035aa566b07cc831cf25352df918b2b894e3`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- almanah
- dkimproxy
- evolution
- evolution-ews
- evolutionWithPlugins
- imapsync
- monkeysphere
- perlPackages.CryptOpenSSLRSA (perl5Packages.CryptOpenSSLRSA)
- perlPackages.MailDKIM (perl5Packages.MailDKIM)
- perlPackages.MojoSAML (perl5Packages.MojoSAML)
- spamassassin
- sympa

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- almanah
- dkimproxy
- evolution
- evolution-ews
- evolutionWithPlugins
- imapsync
- monkeysphere
- perlPackages.CryptOpenSSLRSA (perl5Packages.CryptOpenSSLRSA)
- perlPackages.MailDKIM (perl5Packages.MailDKIM)
- perlPackages.MojoSAML (perl5Packages.MojoSAML)
- spamassassin
- sympa

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- spamassassin

  :white_check_mark: 6 packages built:

- dkimproxy
- imapsync
- perlPackages.CryptOpenSSLRSA (perl5Packages.CryptOpenSSLRSA)
- perlPackages.MailDKIM (perl5Packages.MailDKIM)
- perlPackages.MojoSAML (perl5Packages.MojoSAML)
- sympa

---

spamassassin
<pre>  Non-zero exit status: 5
t/spamd_whitelist_leak.t        (Wstat: 1280 (exited 5) Tests: 8 Failed: 5)
  Failed tests:  1, 3-4, 6, 8
  Non-zero exit status: 5
t/spamd_ssl_z.t                 (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
  Failed tests:  2, 4-5, 7-9
  Non-zero exit status: 6
t/spamd_unix_and_tcp.t          (Wstat: 512 (exited 2) Tests: 10 Failed: 2)
  Failed tests:  3, 8
  Non-zero exit status: 2
t/spamd_user_rules_leak.t       (Wstat: 2048 (exited 8) Tests: 20 Failed: 8)
  Failed tests:  1, 3-6, 9, 15-16
  Non-zero exit status: 8
t/spamd_sql_prefs.t             (Wstat: 2816 (exited 11) Tests: 32 Failed: 11)
  Failed tests:  8, 10-12, 16-17, 23-25, 29, 31
  Non-zero exit status: 11
Files=215, Tests=3371, 889 wallclock secs ( 1.12 usr  0.31 sys + 143.88 cusr 148.49 csys = 293.80 CPU)
Result: FAIL
Failed 34/215 test programs. 186/3371 subtests failed.
make: *** [Makefile:1518: test_dynamic] Error 255</pre>
