From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: 4.0.2 -> 4.1.2
Date: Wed, 01 Apr 2026 13:50:36 +0000
Message-ID: <505695.c4170249318@nixpkgs.nixlore.dev>
In-Reply-To: <505695@nixpkgs.nixlore.dev>
References: <505695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505695#issuecomment-4170249318
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505695`
Commit: [`32a23b79f0564ba2d1a4553c4d21cc96e3340536`](https://github.com/NixOS/nixpkgs/commit/32a23b79f0564ba2d1a4553c4d21cc96e3340536) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32a23b79f0564ba2d1a4553c4d21cc96e3340536..pull/505695/head))
Merge: [`cdae6ae3fe9a6030da540a62119c91c68dfc23ef`](https://github.com/NixOS/nixpkgs/commit/cdae6ae3fe9a6030da540a62119c91c68dfc23ef)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23851307878

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slackdump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slackdump

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- slackdump

---

Error logs: `x86_64-darwin`

slackdump
<pre>2026/04/01 13:49:56 INFO resuming after rate limit
2026/04/01 13:49:56 INFO resuming after rate limit
2026/04/01 13:49:57 INFO got rate limited, sleeping retry_after=1ms error=&quot;slack rate limit exceeded, retry after 1ms&quot;
2026/04/01 13:49:57 INFO got rate limited, sleeping retry_after=1ms error=&quot;slack rate limit exceeded, retry after 1ms&quot;
2026/04/01 13:49:57 INFO resuming after rate limit
2026/04/01 13:49:57 INFO resuming after rate limit
2026/04/01 13:49:57 INFO got rate limited, sleeping retry_after=1ms error=&quot;slack rate limit exceeded, retry after 1ms&quot;
2026/04/01 13:49:57 INFO got rate limited, sleeping retry_after=1ms error=&quot;slack rate limit exceeded, retry after 1ms&quot;
2026/04/01 13:49:57 INFO resuming after rate limit
2026/04/01 13:49:57 INFO resuming after rate limit
2026/04/01 13:49:57 INFO got rate limited, sleeping retry_after=1ms error=&quot;slack rate limit exceeded, retry after 1ms&quot;
2026/04/01 13:49:57 INFO resuming after rate limit
2026/04/01 13:49:58 WARN got network error, sleeping op=read error=&quot;read: network error&quot; delay=4s
--- FAIL: TestWithRetry (4.44s)
    --- FAIL: TestWithRetry/should_honour_the_value_in_the_rate_limit_error (0.43s)
        network_test.go:214: runtime = 430.534125ms, mustCompleteIn = 400ms, ξ = |430.534125ms - 400ms| = 30.534125ms
        network_test.go:216: runtime error 30.534125ms is not within allowed threshold: 20ms
FAIL
FAIL	github.com/rusq/slackdump/v4/internal/network	11.128s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- slackdump
