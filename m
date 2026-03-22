From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: 17.3.0 -> 17.4.0
Date: Sun, 22 Mar 2026 20:01:40 +0000
Message-ID: <502074.c4106887759@nixpkgs.nixlore.dev>
In-Reply-To: <502074@nixpkgs.nixlore.dev>
References: <502074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502074#issuecomment-4106887759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502074`
Commit: `378053cf661c14d44b72384f59be0470d81637fe`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist

  :white_check_mark: 2 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)

---

Error logs: `x86_64-linux`

python314Packages.ocrmypdf
<pre>8 workers [677 items]
.s.....ss.....................................ss.s...................... [ 10%]
..x..................................................................... [ 21%]
...ss......................s.ss.ssss.s.ss..sss.......................... [ 31%]
........................................................................ [ 42%]
x.s...........ssss.......ssssssss..s.s...sss.......sss.sss.............. [ 53%]
.................ssss................................................... [ 63%]
....................x......................................ssssssssssss. [ 74%]
.sssssss..................ss...........................s................ [ 85%]
..........................ss........................................[gw7] node down: Not properly terminated
F
replacing crashed worker gw7
9 workers [677 items]  .....                                                                          [100%]m..ss....
=================================== FAILURES ===================================
______________________________ tests/test_main.py ______________________________
[gw7] linux -- Python 3.14.3 /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/bin/python3.14
worker &#x27;gw7&#x27; crashed while running &#x27;tests/test_main.py::test_decompression_bomb_error&#x27;
=========================== short test summary info ============================
FAILED tests/test_main.py::test_decompression_bomb_error - worker &#x27;gw7&#x27; crashed while running &#x27;tests/test_main.py::test_decompression_bomb_error&#x27;
======= 1 failed, 596 passed, 78 skipped, 3 xfailed in 282.62s (0:04:42) =======</pre>
