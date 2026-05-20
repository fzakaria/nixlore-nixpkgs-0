From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.renault-api: 0.5.8 -> 0.5.9
Date: Wed, 20 May 2026 16:39:08 +0000
Message-ID: <522206.c4500549284@nixpkgs.nixlore.dev>
In-Reply-To: <522206@nixpkgs.nixlore.dev>
References: <522206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522206#issuecomment-4500549284
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522206`
Commit: `bc514d5137a51c3eef856e488ce9f872e333824e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.renault

  :white_check_mark: 2 packages built:

- python313Packages.renault-api
- python314Packages.renault-api

---

tests.home-assistant-components.renault
<pre>tests/components/renault/test_number.py .........                        [ 65%]
tests/components/renault/test_select.py ......                           [ 71%]
tests/components/renault/test_sensor.py ..................               [ 88%]
tests/components/renault/test_services.py ............                   [100%]

=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
400 snapshots passed. 12 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
======================= 104 passed, 2 warnings in 4.16s ========================</pre>
