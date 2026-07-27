From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Mon, 27 Jul 2026 16:39:50 +0000
Message-ID: <545857.c5094075310@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#issuecomment-5094075310
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545857 --package weblate --package restate`
Commit: `a3f17d2079f85e0e72b0d1670e0a522d32b15fbe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- restate

  :white_check_mark: 1 package built:

- weblate

---

restate
<pre>    Committed len=201, last appended=4015
    Committed len=201, last appended=4013
    Committed len=201, last appended=4014
    Committed len=201, last appended=4010
    Committed len=201, last appended=4008
    Committed len=201, last appended=4009
    last_acked=4019, first observed seal at=4020
    Awaiting all appenders to reach at least 200 appends
  stderr ---
    !!!! Running with test-util enabled !!!!

    (test timed out)

  Cancelling due to test failure: 1 test still running
        SLOW [&gt;120.000s] restate-server::replicated_loglet tests::three_logserver_append_after_seal_concurrent
        PASS [ 157.145s] restate-server::replicated_loglet tests::three_logserver_append_after_seal_concurrent
------------
     Summary [ 258.873s] 1347 tests run: 1346 passed (3 slow), 1 timed out, 25 skipped
     TIMEOUT [ 180.015s] restate-bifrost providers::local_loglet::tests::local_loglet_append_after_seal_concurrent
error: test run failed</pre>
