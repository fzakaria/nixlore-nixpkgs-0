From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.yalexs: refactor
Date: Wed, 01 Jul 2026 22:14:57 +0000
Message-ID: <537598.c4860459842@nixpkgs.nixlore.dev>
In-Reply-To: <537598@nixpkgs.nixlore.dev>
References: <537598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537598#issuecomment-4860459842
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537598`
Commit: `42799ef19ae2806e64fbe3eb8b40b3c36188935b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.august

  :white_check_mark: 3 packages built:

- python313Packages.yalexs
- python314Packages.yalexs
- tests.home-assistant-components.yale

---

tests.home-assistant-components.august
<pre>2026-07-01 22:14:24.181 INFO     MainThread homeassistant.setup:setup.py:393 Setting up websocket_api
2026-07-01 22:14:24.181 INFO     MainThread homeassistant.setup:setup.py:393 Setting up application_credentials
2026-07-01 22:14:24.182 INFO     SyncWorker_0 homeassistant.loader:loader.py:783 Loaded august from homeassistant.components.august
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/august/test_camera.py::test_doorbell_refresh_content_token_recover - AttributeError: type object &#x27;Brand&#x27; has no attribute &#x27;YALE_HOME&#x27;
FAILED tests/components/august/test_camera.py::test_doorbell_refresh_content_token_fail - AttributeError: type object &#x27;Brand&#x27; has no attribute &#x27;YALE_HOME&#x27;
FAILED tests/components/august/test_init.py::test_brand_migration_issue - AttributeError: type object &#x27;Brand&#x27; has no attribute &#x27;YALE_HOME&#x27;
=================== 3 failed, 69 passed, 2 warnings in 4.27s ===================</pre>
