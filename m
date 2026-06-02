From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyschlage: 2025.9.0 -> 2026.5.0
Date: Tue, 02 Jun 2026 18:15:32 +0000
Message-ID: <527233.c4605719229@nixpkgs.nixlore.dev>
In-Reply-To: <527233@nixpkgs.nixlore.dev>
References: <527233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527233#issuecomment-4605719229
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527233`
Commit: `da8b127a612a48b655d4942c814fe7e251221be7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.schlage

  :white_check_mark: 2 packages built:

- python313Packages.pyschlage
- python314Packages.pyschlage

---

tests.home-assistant-components.schlage
<pre>prefix     = &#x27;component.schlage.entity.select.auto_lock_time.state.&#x27;
translations = {&#x27;component.schlage.entity.binary_sensor.keypad_disabled.name&#x27;: &#x27;Keypad disabled&#x27;, &#x27;component.schlage.entity.select.au...lect.auto_lock_time.state.0&#x27;: &#x27;Disabled&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.120&#x27;: &#x27;2 minutes&#x27;, ...}
want_translation_states = {&#x27;component.schlage.entity.select.auto_lock_time.state.0&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.120&#x27;,...ponent.schlage.entity.select.auto_lock_time.state.30&#x27;, &#x27;component.schlage.entity.select.auto_lock_time.state.300&#x27;, ...}

tests/components/schlage/test_select.py:47: AssertionError
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/schlage/test_select.py::test_auto_lock_time_translations - AssertionError: assert {&#x27;component.s...ate.300&#x27;, ...} == {&#x27;component.s...at...
=================== 1 failed, 47 passed, 2 warnings in 2.45s ===================</pre>
