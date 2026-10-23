From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spamassassin: enable strictDeps, enable structuredAttrs
Date: Fri, 23 Oct 2026 23:03:44 +0000
Message-ID: <577552.c6376469390@nixpkgs.nixlore.dev>
In-Reply-To: <577552@nixpkgs.nixlore.dev>
References: <577552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577552#issuecomment-6376469390
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577552 --tests`
Commit: `ffb7624ed17a1d3e5c13a24af69716b23f242645`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- spamassassin

---

spamassassin
<pre>  Non-zero exit status: 5
t/spamd_whitelist_leak.t        (Wstat: 1280 (exited 5) Tests: 8 Failed: 5)
  Failed tests:  1, 3-4, 6, 8
  Non-zero exit status: 5
t/spamd_user_rules_leak.t       (Wstat: 2048 (exited 8) Tests: 20 Failed: 8)
  Failed tests:  1, 3-6, 9, 15-16
  Non-zero exit status: 8
t/spamd_sql_prefs.t             (Wstat: 2816 (exited 11) Tests: 32 Failed: 11)
  Failed tests:  8, 10-12, 16-17, 23-25, 29, 31
  Non-zero exit status: 11
t/spamd_kill_restart_rr.t       (Wstat: 768 (exited 3) Tests: 93 Failed: 3)
  Failed tests:  91-93
  Non-zero exit status: 3
t/spamd_kill_restart.t          (Wstat: 768 (exited 3) Tests: 93 Failed: 3)
  Failed tests:  91-93
  Non-zero exit status: 3
Files=215, Tests=3519, 269 wallclock secs ( 0.94 usr  0.39 sys + 132.40 cusr 133.28 csys = 267.01 CPU)
Result: FAIL
Failed 34/215 test programs. 206/3519 subtests failed.
make: *** [Makefile:1518: test_dynamic] Error 255</pre>
