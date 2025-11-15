From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiomodernforms: replace async-timeout with asyncio.timeout
Date: Sat, 15 Nov 2025 10:05:03 +0000
Message-ID: <461133.c3536277332@nixpkgs.nixlore.dev>
In-Reply-To: <461133@nixpkgs.nixlore.dev>
References: <461133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461133#issuecomment-3536277332
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These still fail on darwin with this pr:

## `nixpkgs-review` result for [#461133](https://github.com/NixOS/nixpkgs/pull/461133)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461133`
Commit: [`08b01b4771281dd90917d552adb429457f0191f3`](https://github.com/NixOS/nixpkgs/commit/08b01b4771281dd90917d552adb429457f0191f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08b01b4771281dd90917d552adb429457f0191f3..pull/461133/head))
Merge: [`b2b72545ff4af78da5f220f4a8928d31a350eb90`](https://github.com/NixOS/nixpkgs/commit/b2b72545ff4af78da5f220f4a8928d31a350eb90)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/19388005408

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.modern_forms
- python312Packages.aiomodernforms
- python312Packages.aiomodernforms.dist
- python313Packages.aiomodernforms
- python313Packages.aiomodernforms.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.modern_forms
- python312Packages.aiomodernforms
- python312Packages.aiomodernforms.dist
- python313Packages.aiomodernforms
- python313Packages.aiomodernforms.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.aiomodernforms
- python312Packages.aiomodernforms.dist
- python313Packages.aiomodernforms
- python313Packages.aiomodernforms.dist

---

Error logs: `x86_64-darwin`

python312Packages.aiomodernforms
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/x20m77c61fsrnyg2qcy5pdyflzrgxpk3-python3.12-aiohttp-3.13.2/lib/python3.12/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_aiomodernforms.py::test_basic_status - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_command - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_away - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_adaptive_learning - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_invalid_setting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_server_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_reboot - PermissionError: [Errno 1] Operation not permitted
================== 2 passed, 2 deselected, 15 errors in 1.60s ==================</pre>

python313Packages.aiomodernforms
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/yk1bm32jwrcmrksfl1y24zinkc2cgx29-python3.13-aiohttp-3.13.2/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_aiomodernforms.py::test_basic_status - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_command - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_away - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_adaptive_learning - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_invalid_setting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_server_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_reboot - PermissionError: [Errno 1] Operation not permitted
================== 2 passed, 2 deselected, 15 errors in 1.43s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.aiomodernforms
- python312Packages.aiomodernforms.dist
- python313Packages.aiomodernforms
- python313Packages.aiomodernforms.dist

---

Error logs: `aarch64-darwin`

python312Packages.aiomodernforms
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/c324nyk61k5621sqfgmhl42vfpkbj2mb-python3.12-aiohttp-3.13.2/lib/python3.12/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_aiomodernforms.py::test_basic_status - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_command - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_away - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_adaptive_learning - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_invalid_setting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_server_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_reboot - PermissionError: [Errno 1] Operation not permitted
================== 2 passed, 2 deselected, 15 errors in 0.91s ==================</pre>

python313Packages.aiomodernforms
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/i2xgagr7p8pw3ak7slc0bzp3cc4fdnp7-python3.13-aiohttp-3.13.2/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
=========================== short test summary info ============================
ERROR tests/test_aiomodernforms.py::test_basic_status - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_command - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_light_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_datetime - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_int - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_fan_sleep_clear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_away - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_adaptive_learning - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_invalid_setting - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_server_error - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_aiomodernforms.py::test_reboot - PermissionError: [Errno 1] Operation not permitted
================== 2 passed, 2 deselected, 15 errors in 0.88s ==================</pre>
