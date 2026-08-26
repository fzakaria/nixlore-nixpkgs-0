From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reolink-aio: 0.21.9 -> 0.21.13
Date: Wed, 26 Aug 2026 14:20:01 +0000
Message-ID: <556741.c5426704572@nixpkgs.nixlore.dev>
In-Reply-To: <556741@nixpkgs.nixlore.dev>
References: <556741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556741#issuecomment-5426704572
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556741`
Commit: `d0c571f515b4b9e2dff45f083fbd4afb0a959c09`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.reolink

  :white_check_mark: 2 packages built:

- python313Packages.reolink-aio
- python314Packages.reolink-aio

---

tests.home-assistant-components.reolink
<pre>tests/conftest.py:153
  /build/source/tests/conftest.py:153: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 370 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/reolink/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
    ......
      ...
        &#x27;GetIsp&#x27;: dict({
  -       &#x27;0&#x27;: 6,
  +       &#x27;0&#x27;: 5,
  -       &#x27;null&#x27;: 6,
  +       &#x27;null&#x27;: 5,
        }),
      ...
    })
================== 1 failed, 189 passed, 2 warnings in 23.16s ==================</pre>
