From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.homematicip_local: 2.6.0 -> 2.7.3
Date: Sat, 16 May 2026 10:48:25 +0000
Message-ID: <517482.c4466622376@nixpkgs.nixlore.dev>
In-Reply-To: <517482@nixpkgs.nixlore.dev>
References: <517482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517482#issuecomment-4466622376
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517482`
Commit: `5bb092050fa1a305f2693a9c0ed6adc08fd615c1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.homematicip_local

  :white_check_mark: 16 packages built:

- python313Packages.aiohomematic-test-support
- python313Packages.aiohomematic-test-support.dist
- python313Packages.openccu-data
- python313Packages.openccu-data.dist
- python313Packages.pydevccu
- python313Packages.pydevccu.dist
- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.aiohomematic-config.dist
- python314Packages.aiohomematic-test-support
- python314Packages.aiohomematic-test-support.dist
- python314Packages.aiohomematic.dist
- python314Packages.openccu-data
- python314Packages.openccu-data.dist
- python314Packages.pydevccu
- python314Packages.pydevccu.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.homematicip_local
<pre>ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_6button_all_subtypes[action_left_bottom_long-5-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_6button_all_subtypes[action_right_bottom_short-6-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_6button_all_subtypes[action_right_bottom_long-6-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_1_short-1-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_1_long-1-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_2_short-2-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_2_long-2-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_3_short-3-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_3_long-3-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_4_short-4-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_4_long-4-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_5_short-5-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_5_long-5-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_6_short-6-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_6_long-6-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_7_short-7-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_7_long-7-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_8_short-8-press_short] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
ERROR tests/test_blueprints.py::TestAllButtonSubtypes::test_8button_all_subtypes[action_8_long-8-press_long] - PermissionError: [Errno 13] Permission denied: &#x27;/nix/store/s5953y07a8xn8bxb...
======================= 733 passed, 65 errors in 10.95s ========================</pre>
