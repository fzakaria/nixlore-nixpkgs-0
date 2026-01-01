From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3-image: 3.2.4 -> 3.2.6
Date: Thu, 01 Jan 2026 11:14:06 +0000
Message-ID: <475844.c3703568205@nixpkgs.nixlore.dev>
In-Reply-To: <475844@nixpkgs.nixlore.dev>
References: <475844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475844#issuecomment-3703568205
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475844`
Commit: `b51c9c4624f7eea7757194f15ac7ad9256420a99`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- brutespray
- freerdp
- medusa
- medusa.man
- python313Packages.pysdl3
- python313Packages.pysdl3.dist
- python314Packages.pysdl3
- python314Packages.pysdl3.dist
- remmina
- sdl3-image
- sdl3-image.dev
- sdl3-image.lib

---

Error logs: `aarch64-darwin`

sdl3-image
<pre>2026-01-01 11:13:25.906 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: &gt;&gt;&gt; Test &#x27;Images&#x27;: Failed
2026-01-01 11:13:25.907 testimage[38225:10659922]  01/01/26 11:13:25: Total Suite runtime: 0.4 sec
2026-01-01 11:13:25.907 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Suite Summary: Total=1 Passed=0 Failed=1 Skipped=0
2026-01-01 11:13:25.907 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: &gt;&gt;&gt; Suite &#x27;img&#x27;: Failed
2026-01-01 11:13:25.907 testimage[38225:10659922]  01/01/26 11:13:25: Total Run runtime: 0.4 sec
2026-01-01 11:13:25.907 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: Run Summary: Total=1 Passed=0 Failed=1 Skipped=0
2026-01-01 11:13:25.907 testimage[38225:10659922] ERROR: 01/01/26 11:13:25: &gt;&gt;&gt; Run /w seed &#x27;FFV2CM6EQZWNNUAB&#x27;: Failed
2026-01-01 11:13:25.907 testimage[38225:10659922]  01/01/26 11:13:25: Harness input to repro failures:
2026-01-01 11:13:25.907 testimage[38225:10659922]  01/01/26 11:13:25:  --seed FFV2CM6EQZWNNUAB --filter Images
2026-01-01 11:13:25.907 testimage[38225:10659922]  01/01/26 11:13:25: Exit code: 1

0% tests passed, 1 tests failed out of 1

Total Test time (real) =   3.86 sec

The following tests FAILED:
	  1 - testimage (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
