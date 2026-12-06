From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: 10.10.0 -> 2026.6.2
Date: Sun, 06 Dec 2026 15:16:19 +0000
Message-ID: <587469.c7459706953@nixpkgs.nixlore.dev>
In-Reply-To: <587469@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469#issuecomment-7459706953
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587469`
Commit: `1eeba62b18b442699f8260f04cf4b8a473438d2c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- betaflight-configurator

---

betaflight-configurator
<pre> FAIL  test/js/magCalibration.invariance.test.js &gt; magCalibration invariance &gt; (a) idempotence: recovers true mount R_true under an applied capture config
Error: Test timed out in 5000ms.
If this is a long-running test, pass a timeout value as the last argument or configure it globally with &quot;testTimeout&quot;.
 ❯ test/js/magCalibration.invariance.test.js:120:5
    118|
    119| describe(&quot;magCalibration invariance&quot;, () =&gt; {
    120|     it(&quot;(a) idempotence: recovers true mount R_true under an applied c…
       |     ^
    121|         const rng = mulberry32(0xf00dcafe);
    122|

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/1]⎯

 Test Files  1 failed | 72 passed (73)
      Tests  1 failed | 806 passed (807)
   Start at  15:14:48
   Duration  53.56s (transform 109.09s, setup 10.55s, import 239.83s, tests 36.76s, environment 200.96s)

</pre>
