From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] coturn: 4.9.0 -> 4.13.1
Date: Sun, 21 Jun 2026 17:21:52 +0000
Message-ID: <533868.r4540034802@nixpkgs.nixlore.dev>
In-Reply-To: <533868@nixpkgs.nixlore.dev>
References: <533868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533868#pullrequestreview-4540034802
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533868 --additional-package coturn.tests`
Commit: `998ba0600d6c614629d1e86493c1c047fcb6ed46`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- turn-rs

  :white_check_mark: 2 packages built:

- coturn
- coturn.tests.coturn

---

turn-rs
<pre>1: (7260): INFO: start_mclient: msz=4, tot_send_msgs=0, tot_recv_msgs=0, tot_send_bytes ~ 0, tot_recv_bytes ~ 0
2: (7260): INFO: start_mclient: msz=4, tot_send_msgs=0, tot_recv_msgs=0, tot_send_bytes ~ 0, tot_recv_bytes ~ 0
3: (7260): INFO: start_mclient: msz=4, tot_send_msgs=10, tot_recv_msgs=10, tot_send_bytes ~ 1000, tot_recv_bytes ~ 1000
4: (7260): INFO: start_mclient: msz=4, tot_send_msgs=10, tot_recv_msgs=10, tot_send_bytes ~ 1000, tot_recv_bytes ~ 1000
5: (7260): INFO: start_mclient: msz=1, tot_send_msgs=20, tot_recv_msgs=20, tot_send_bytes ~ 2000, tot_recv_bytes ~ 2000
5: (7260): INFO: start_mclient: tot_send_msgs=20, tot_recv_msgs=20
5: (7260): INFO: start_mclient: tot_send_bytes ~ 2000, tot_recv_bytes ~ 2000
5: (7260): INFO: Total transmit time is 4
5: (7260): INFO: Total lost packets 0 (0.000000%), total send dropped 4 (16.666667%)
5: (7260): INFO: Average round trip delay 2.050000 ms; min = 0 ms, max = 20 ms
5: (7260): INFO: Average jitter 4.250000 ms; min = 0 ms, max = 21 ms

failures:
    integration_testing_with_coturn_uclient

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 7.43s

error: test failed, to rerun pass `--test turn`</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
