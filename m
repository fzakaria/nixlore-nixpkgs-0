From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.3 -> 2026.10.7
Date: Mon, 02 Nov 2026 03:20:06 +0000
Message-ID: <581699.c6568232457@nixpkgs.nixlore.dev>
In-Reply-To: <581699@nixpkgs.nixlore.dev>
References: <581699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581699#issuecomment-6568232457
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581699`
Commit: `1c31daf31a5c8b58116321cc38bcf2b07cdc1cd7`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- aurral

  ✅ 1 package built:

- cloudflared

---

aurral
<pre>- ]
+ []

 ❯ .tests/inbox-refresh-queue.test.ts:273:12
    271|     });
    272|     const shows = dbOps.getInboxItems(userId, { kinds: [&quot;show&quot;] });
    273|     assert.deepEqual(
       |            ^
    274|       shows
    275|         .filter((item) =&gt; item != null)

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/1]⎯

 Test Files  1 failed | 363 passed (364)
      Tests  1 failed | 2591 passed (2592)
   Start at  03:19:00
   Duration  28.10s (tests 50%, import 30%, transform 18%, setup 2%, worker 1%)

[ELIFECYCLE] Test failed. See above for more details.</pre>
