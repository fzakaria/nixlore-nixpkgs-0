From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vsure: 2.6.9 -> 2.7.0
Date: Tue, 02 Jun 2026 18:17:24 +0000
Message-ID: <527236.c4605739625@nixpkgs.nixlore.dev>
In-Reply-To: <527236@nixpkgs.nixlore.dev>
References: <527236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527236#issuecomment-4605739625
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527236`
Commit: `7e66e944a0f805cb08e6d2326b04eb82af784c5c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.verisure

  :white_check_mark: 2 packages built:

- python313Packages.vsure
- python314Packages.vsure

---

tests.home-assistant-components.verisure
<pre>
/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/unittest/mock.py:1241: TypeError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded verisure from homeassistant.components.verisure
------------------------------ Captured log call -------------------------------
2026-06-02 18:17:19.813 INFO     SyncWorker_0 homeassistant.loader:loader.py:785 Loaded verisure from homeassistant.components.verisure
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/verisure/test_config_flow.py::test_verisure_errors[LoginError-invalid_auth] - TypeError: LoginError.__init__() missing 1 required positional argument: &#x27;m...
FAILED tests/components/verisure/test_config_flow.py::test_reauth_flow_errors[LoginError-invalid_auth] - TypeError: LoginError.__init__() missing 1 required positional argument: &#x27;m...
=================== 2 failed, 10 passed, 2 warnings in 0.92s ===================</pre>
