From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyenphase: 2.4.5 -> 2.4.6
Date: Sat, 28 Mar 2026 20:22:32 +0000
Message-ID: <504413.c4148750431@nixpkgs.nixlore.dev>
In-Reply-To: <504413@nixpkgs.nixlore.dev>
References: <504413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504413#issuecomment-4148750431
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504413`
Commit: [`f90f05d78ec782aa18a0f79ad8b046bd63a6668d`](https://github.com/NixOS/nixpkgs/commit/f90f05d78ec782aa18a0f79ad8b046bd63a6668d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f90f05d78ec782aa18a0f79ad8b046bd63a6668d..pull/504413/head))
Merge: [`37a4d9090db475e0fc63d4cfefe556720e9c96d1`](https://github.com/NixOS/nixpkgs/commit/37a4d9090db475e0fc63d4cfefe556720e9c96d1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23693491644

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pyenphase
- python313Packages.pyenphase.dist
- python314Packages.pyenphase
- python314Packages.pyenphase.dist
- tests.home-assistant-component-tests.enphase_envoy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.enphase_envoy

  :white_check_mark: 4 packages built:

- python313Packages.pyenphase
- python313Packages.pyenphase.dist
- python314Packages.pyenphase
- python314Packages.pyenphase.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.enphase_envoy
<pre>  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

tests/components/enphase_envoy/test_binary_sensor.py: 7 warnings
tests/components/enphase_envoy/test_config_flow.py: 27 warnings
tests/components/enphase_envoy/test_diagnostics.py: 5 warnings
tests/components/enphase_envoy/test_init.py: 16 warnings
tests/components/enphase_envoy/test_number.py: 16 warnings
tests/components/enphase_envoy/test_select.py: 59 warnings
tests/components/enphase_envoy/test_sensor.py: 73 warnings
tests/components/enphase_envoy/test_switch.py: 14 warnings
  /nix/store/jf54czcwvh5302ladmb9d7v7k2j9y7gn-python3.14-pyjwt-2.11.0/lib/python3.14/site-packages/jwt/api_jwt.py:153: InsecureKeyLengthWarning: The HMAC key is 6 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    return self._jws.encode(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 1182 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/enphase_envoy/test_diagnostics.py::test_entry_diagnostics_with_interface_information[envoy_metered_batt_relay] - AssertionError: assert [+ received] == [- snapshot]
================= 1 failed, 216 passed, 219 warnings in 26.57s =================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyenphase
- python313Packages.pyenphase.dist
- python314Packages.pyenphase
- python314Packages.pyenphase.dist
