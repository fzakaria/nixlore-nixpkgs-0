From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] aurral: run unit and integration tests; add passthru.tests
Date: Mon, 21 Sep 2026 22:36:33 +0000
Message-ID: <565541.c5768472558@nixpkgs.nixlore.dev>
In-Reply-To: <565541@nixpkgs.nixlore.dev>
References: <565541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565541#issuecomment-5768472558
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565541 --additional-package aurral.tests`
Commit: `a656b85662584c186a22e35c27cf5d55a3867247`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aurral
- aurral.tests

---

aurral
<pre>✔ resolveWeeklyFlowTrackContext replaces a stale album MBID before resolving duration (406.012803ms)
[WeeklyFlowWorker] All jobs complete for 1a2d1572-e658-41c7-bdba-5a0a4f122cc9, ensuring playlists...
✔ weekly flow completion sends display name and track library path (55.762205ms)
✔ yt-dlp output receives Aurral&#x27;s canonical Navidrome tags (72.6776ms)
✔ startup repair merges partial grouping and legacy comment identities (55.986909ms)
✔ startup repair tags existing completed yt-dlp M4As (61.064949ms)
ℹ tests 1120
ℹ suites 0
ℹ pass 1119
ℹ fail 0
ℹ cancelled 1
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 168411.986995

✖ failing tests:

test at .tests/library/library-watch-process.test.js:160:1
✖ a missing root is reported through the child without synchronous filesystem access (10001.323899ms)
  &#x27;test timed out after 10000ms&#x27;</pre>
