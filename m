From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.3 -> 2026.10.7
Date: Sun, 01 Nov 2026 18:26:15 +0000
Message-ID: <581699.c6562048979@nixpkgs.nixlore.dev>
In-Reply-To: <581699@nixpkgs.nixlore.dev>
References: <581699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581699#issuecomment-6562048979
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581699`
Commit: `1c31daf31a5c8b58116321cc38bcf2b07cdc1cd7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- aurral

  :white_check_mark: 1 package built:

- cloudflared

---

aurral
<pre>- 2
+ 1

 ❯ .tests/download/album-source-grabs.test.ts:2455:10
    2453|   };
    2454|   while (payload) payload = await processUsenetPipelinePayload(payload…
    2455|   assert.equal(append.mock.calls.length, 2);
       |          ^
    2456|   for (const id of ids) {
    2457|     const job = downloadTracker.getJob(id);

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/1]⎯

 Test Files  1 failed | 363 passed (364)
      Tests  1 failed | 2591 passed (2592)
   Start at  18:24:33
   Duration  95.60s (tests 43%, import 32%, transform 23%, setup 2%, worker 1%)

[ELIFECYCLE] Test failed. See above for more details.</pre>
