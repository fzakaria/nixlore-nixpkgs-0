From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wyoming: 1.8.0 -> 1.9.0
Date: Thu, 14 May 2026 22:35:13 +0000
Message-ID: <520229.c4455271447@nixpkgs.nixlore.dev>
In-Reply-To: <520229@nixpkgs.nixlore.dev>
References: <520229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520229#issuecomment-4455271447
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520229`
Commit: `31ce586a5d3d3c77c1dc32db0bc6b07dc094df65`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.wyoming

  :white_check_mark: 10 packages built:

- python313Packages.wyoming
- python313Packages.wyoming.dist
- python314Packages.wyoming
- python314Packages.wyoming.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.wyoming
<pre>INFO:asyncio:&lt;_UnixReadPipeTransport fd=25 polling&gt; was closed by peer
---------------------------- Captured log teardown -----------------------------
2026-05-14 22:34:45.707 INFO     MainThread asyncio:unix_events.py:559 &lt;_UnixReadPipeTransport fd=23 polling&gt; was closed by peer
2026-05-14 22:34:45.709 INFO     MainThread asyncio:base_subprocess.py:236 &lt;_UnixSubprocessTransport pid=427 running stdout=&lt;_UnixReadPipeTransport closed fd=23 closed&gt; stderr=&lt;_UnixReadPipeTransport fd=25 polling&gt;&gt; exited with return code 254
2026-05-14 22:34:45.709 INFO     MainThread asyncio:unix_events.py:559 &lt;_UnixReadPipeTransport fd=25 polling&gt; was closed by peer
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
13 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/wyoming/test_satellite.py::test_announce - TimeoutError
================== 1 failed, 79 passed, 2 warnings in 11.20s ===================</pre>
