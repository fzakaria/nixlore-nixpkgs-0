From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.viser: 1.0.20 -> 1.0.27 + clean
Date: Fri, 15 May 2026 23:51:20 +0000
Message-ID: <514883.c4464583943@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883#issuecomment-4464583943
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514883`
Commit: `6a8aed7f5d80ead68f26cd07507f53d8e32cce76`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 2 packages built:

- python313Packages.viser
- python313Packages.viser.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

---

Error logs: `x86_64-linux`

python314Packages.viser
<pre>FAILED tests/e2e/test_uplot_zoom.py::test_x_zoom_survives_data_update_with_tuple_range[chromium] - assert [-100, 0] == [-50.0, -10.0]

  At index 0 diff: -100 != -50.0

  Full diff:
    [
  -     -50.0,
  -     -10.0,
  ?        -
  +     -100,
  +     0,
    ]
FAILED tests/e2e/test_as_html.py::test_as_html_dark_mode[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_advanced_scene.py::test_mesh_simple_wireframe[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_as_html.py::test_as_html_renders_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_multi_client.py::test_two_clients_see_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_scene_node_drag.py::test_scene_node_drag_callback_removal[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_multi_client.py::test_scene_update_visible_to_both[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_bug_hover_visibility.py::test_hover_count_resets_on_visibility_toggle[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
=========== 13 failed, 660 passed, 813 warnings in 464.57s (0:07:44) ===========</pre>

---

Error logs: `aarch64-linux`

python313Packages.viser
<pre>Call log:
  - Expect &quot;to_be_visible&quot; with timeout 5000ms
  - waiting for get_by_role(&quot;button&quot;, name=&quot;Disabled Btn&quot;)
FAILED tests/e2e/test_scene_objects.py::test_arrows_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_uplot_zoom.py::test_x_tuple_range_without_explicit_auto_locks_initial_bounds[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_as_html.py::test_serializer_as_html[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_advanced_scene.py::test_transform_controls_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_modifier_filtering.py::test_pointer_event_plain_click_fires_with_no_modifier_filter[chromium] - playwright._impl._errors.TimeoutError: Locator.bounding_box: Timeout 30000ms exceeded.
Call log:
  - waiting for locator(&quot;canvas&quot;).first
FAILED tests/e2e/test_modifier_filtering.py::test_rect_select_fires_with_matching_modifier[chromium] - playwright._impl._errors.TimeoutError: Locator.bounding_box: Timeout 30000ms exceeded.
Call log:
  - waiting for locator(&quot;canvas&quot;).first
FAILED tests/e2e/test_multi_client.py::test_two_clients_see_gui[chromium] - AssertionError: Locator expected to be visible
Actual value: None
Error: element(s) not found
Call log:
  - Expect &quot;to_be_visible&quot; with timeout 5000ms
  - waiting for get_by_role(&quot;button&quot;, name=&quot;Shared Button&quot;)
============ 96 failed, 577 passed, 4 warnings in 168.16s (0:02:48) ============</pre>

python314Packages.viser
<pre>Call log:
  - Expect &quot;to_be_visible&quot; with timeout 5000ms
  - waiting for get_by_role(&quot;button&quot;, name=&quot;Disabled Btn&quot;)
FAILED tests/e2e/test_advanced_scene.py::test_transform_controls_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_scene_objects.py::test_arrows_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_as_html.py::test_serializer_as_html[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_uplot_zoom.py::test_x_tuple_range_without_explicit_auto_locks_initial_bounds[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_modifier_filtering.py::test_pointer_event_plain_click_fires_with_no_modifier_filter[chromium] - playwright._impl._errors.TimeoutError: Locator.bounding_box: Timeout 30000ms exceeded.
Call log:
  - waiting for locator(&quot;canvas&quot;).first
FAILED tests/e2e/test_modifier_filtering.py::test_rect_select_fires_with_matching_modifier[chromium] - playwright._impl._errors.TimeoutError: Locator.bounding_box: Timeout 30000ms exceeded.
Call log:
  - waiting for locator(&quot;canvas&quot;).first
FAILED tests/e2e/test_multi_client.py::test_two_clients_see_gui[chromium] - AssertionError: Locator expected to be visible
Actual value: None
Error: element(s) not found
Call log:
  - Expect &quot;to_be_visible&quot; with timeout 5000ms
  - waiting for get_by_role(&quot;button&quot;, name=&quot;Shared Button&quot;)
=========== 96 failed, 577 passed, 14 warnings in 169.23s (0:02:49) ============</pre>
