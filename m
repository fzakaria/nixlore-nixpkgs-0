From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3pystatus: 3.35-unstable-2024-06-13 -> 3.35-unstable-2025-06-24
Date: Thu, 16 Oct 2025 19:44:36 +0000
Message-ID: <452605.c3412594090@nixpkgs.nixlore.dev>
In-Reply-To: <452605@nixpkgs.nixlore.dev>
References: <452605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452605#issuecomment-3412594090
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452605`
Commit: [`9d09ce7296411bab43f24e45224731b3a3c9b9c5`](https://github.com/NixOS/nixpkgs/commit/9d09ce7296411bab43f24e45224731b3a3c9b9c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d09ce7296411bab43f24e45224731b3a3c9b9c5..pull/452605/head))
Merge: [`1411ea6eff2c4da3d2108739f2b4e6cd8c30e349`](https://github.com/NixOS/nixpkgs/commit/1411ea6eff2c4da3d2108739f2b4e6cd8c30e349)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18572707382

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- i3pystatus
- i3pystatus.dist

---

Error logs: `x86_64-linux`

i3pystatus
<pre>&gt;       return open_func(self.baseFilename, self.mode,
                         encoding=self.encoding, errors=self.errors)
E       FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/.i3pystatus-688&#x27;

/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/logging/__init__.py:1248: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_buds.py::TestBuds::test_combined_battery - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_combined_battery_drift - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_combined_battery_drift_case - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_decrement_equalizer_from_off - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_increment_equalizer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_placement_idle - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_placement_wearing - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_run_device_connected - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_set_equalizer_direct - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_toggle_amb - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_toggle_anc - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_touchpad_disable - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_touchpad_enable - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
======================== 13 failed, 133 passed in 2.28s ========================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- i3pystatus
- i3pystatus.dist

---

Error logs: `aarch64-linux`

i3pystatus
<pre>&gt;       return open_func(self.baseFilename, self.mode,
                         encoding=self.encoding, errors=self.errors)
E       FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/.i3pystatus-688&#x27;

/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/lib/python3.13/logging/__init__.py:1248: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_buds.py::TestBuds::test_combined_battery - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_combined_battery_drift - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_combined_battery_drift_case - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_decrement_equalizer_from_off - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_increment_equalizer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_placement_idle - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_placement_wearing - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_run_device_connected - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_set_equalizer_direct - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_toggle_amb - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_toggle_anc - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_touchpad_disable - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
FAILED tests/test_buds.py::TestBuds::test_touchpad_enable - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/...
======================== 13 failed, 133 passed in 1.91s ========================</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
