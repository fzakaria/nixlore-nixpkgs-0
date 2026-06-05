From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hole: 0.9.1 -> 0.9.2
Date: Fri, 05 Jun 2026 18:08:22 +0000
Message-ID: <528516.c4634215204@nixpkgs.nixlore.dev>
In-Reply-To: <528516@nixpkgs.nixlore.dev>
References: <528516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528516#issuecomment-4634215204
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528516`
Commit: `781819f6bd90431f9729b7e51c4b24ed8e776272`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.pi_hole

  :white_check_mark: 2 packages built:

- python313Packages.hole
- python314Packages.hole

---

tests.home-assistant-components.pi_hole
<pre>  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/pi_hole/test_config_flow.py::test_flow_user_with_api_key_v5 - TypeError: HoleError.__init__() missing 1 required positional argument: &#x27;me...
FAILED tests/components/pi_hole/test_config_flow.py::test_flow_user_invalid - TypeError: HoleError.__init__() missing 1 required positional argument: &#x27;me...
FAILED tests/components/pi_hole/test_config_flow.py::test_flow_reauth - assert 0 == 1
FAILED tests/components/pi_hole/test_config_flow.py::test_flow_error_response - TypeError: HoleError.__init__() missing 1 required positional argument: &#x27;me...
FAILED tests/components/pi_hole/test_diagnostics.py::test_diagnostics - assert False
FAILED tests/components/pi_hole/test_init.py::test_setup_api_v5[config_entry_data0-apikey] - assert False
FAILED tests/components/pi_hole/test_init.py::test_setup_with_defaults_v5 - assert False
FAILED tests/components/pi_hole/test_init.py::test_setup_without_api_version - assert False
FAILED tests/components/pi_hole/test_init.py::test_switch - assert False
FAILED tests/components/pi_hole/test_repairs.py::test_change_api_5_to_6 - assert False
================== 10 failed, 16 passed, 2 warnings in 1.31s ===================</pre>
