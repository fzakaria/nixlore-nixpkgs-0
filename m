From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.caldav: 2.2.6 -> 3.2.1
Date: Sun, 05 Apr 2026 18:11:22 +0000
Message-ID: <496405.c4189293871@nixpkgs.nixlore.dev>
In-Reply-To: <496405@nixpkgs.nixlore.dev>
References: <496405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496405#issuecomment-4189293871
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496405`
Commit: `a967125b2f566ebf74058afbe86fcc1988cef5e5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.caldav

  :white_check_mark: 10 packages built:

- calendar-cli
- calendar-cli.dist
- errands
- gtg
- open-web-calendar
- open-web-calendar.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python314Packages.caldav
- python314Packages.caldav.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.caldav
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/caldav/test_todo.py:8: in &lt;module&gt;
    from caldav.objects import Todo
E   ModuleNotFoundError: No module named &#x27;caldav.objects&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/caldav/test_calendar.py
ERROR tests/components/caldav/test_todo.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 2 errors in 1.12s =========================</pre>
