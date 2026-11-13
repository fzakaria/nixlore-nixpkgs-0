From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-roborock: 7.15.2 -> 7.22.0
Date: Fri, 13 Nov 2026 21:30:50 +0000
Message-ID: <587843.c6865401826@nixpkgs.nixlore.dev>
In-Reply-To: <587843@nixpkgs.nixlore.dev>
References: <587843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587843#issuecomment-6865401826
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587843`
Commit: `77e4d599d39770ac06f33ca542ebf0f9a8a281c8`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.roborock

  ✅ 2 packages built:

- python314Packages.python-roborock
- python313Packages.python-roborock

---

tests.home-assistant-components.roborock
<pre>tests/components/roborock/test_button.py: 142 warnings
tests/components/roborock/test_config_flow.py: 8 warnings
tests/components/roborock/test_diagnostics.py: 4 warnings
tests/components/roborock/test_image.py: 58 warnings
tests/components/roborock/test_init.py: 88 warnings
tests/components/roborock/test_number.py: 24 warnings
tests/components/roborock/test_select.py: 133 warnings
tests/components/roborock/test_sensor.py: 44 warnings
tests/components/roborock/test_switch.py: 168 warnings
tests/components/roborock/test_time.py: 36 warnings
tests/components/roborock/test_vacuum.py: 434 warnings
  /nix/store/m5pih20nf59nzl9n3sizkvvvqvwpwqfg-python3.14-python-roborock-7.22.0/lib/python3.14/site-packages/roborock/data/v1/v1_containers.py:275: DeprecationWarning: StatusV2.dock_state is deprecated and will be removed in a future release. Use StatusTrait.dock_state or get_dock_state instead.
    return self.dock_state == RoborockDockState.charging

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 259 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/roborock/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
================ 1 failed, 304 passed, 2358 warnings in 18.30s =================</pre>
