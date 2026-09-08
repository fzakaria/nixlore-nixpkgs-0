From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] umami: 3.2.0 -> 3.3.1
Date: Tue, 08 Sep 2026 21:47:37 +0000
Message-ID: <561276.c5592315708@nixpkgs.nixlore.dev>
In-Reply-To: <561276@nixpkgs.nixlore.dev>
References: <561276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561276#issuecomment-5592315708
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561276`
Commit: `da78167cc50f7327fa0e3190c11f18fac55c4494`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- umami

---

umami
<pre>If this is a long-running test, pass a timeout value as the last argument or configure it globally with &quot;testTimeout&quot;.
 ❯ src/lib/two-factor/backup-codes.test.ts:49:3
     47|   });
     48|
     49|   test(&#x27;returns null for an unknown code&#x27;, async () =&gt; {
       |   ^
     50|     const { hashed } = await generateBackupCodes();
     51|

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/1]⎯

 Test Files  1 failed | 94 passed (95)
      Tests  1 failed | 738 passed (739)
   Start at  21:42:02
   Duration  101.11s (transform 20.34s, setup 81.83s, import 458.15s, tests 59.24s, environment 335.56s)

[ELIFECYCLE] Test failed. See above for more details.
</pre>
