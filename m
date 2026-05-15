From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.viser: 1.0.20 -> 1.0.27 + clean
Date: Fri, 15 May 2026 22:57:25 +0000
Message-ID: <514883.c4464369606@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883#issuecomment-4464369606
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514883`
Commit: `b782a6bcb8723f4b36ca260ed35b9291de895b6d`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

---

Error logs: `aarch64-linux`

python313Packages.viser
<pre>Call log:
  - Expect &quot;to_be_visible&quot; with timeout 5000ms
  - waiting for get_by_role(&quot;button&quot;, name=&quot;Disabled Btn&quot;)
FAILED tests/e2e/test_uplot_zoom.py::test_x_tuple_range_without_explicit_auto_locks_initial_bounds[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_advanced_scene.py::test_transform_controls_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_scene_objects.py::test_arrows_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_as_html.py::test_serializer_as_html[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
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
============ 96 failed, 577 passed, 4 warnings in 168.10s (0:02:48) ============</pre>

python314Packages.viser
<pre>Call log:
  - Expect &quot;to_be_visible&quot; with timeout 5000ms
  - waiting for get_by_role(&quot;button&quot;, name=&quot;Disabled Btn&quot;)
FAILED tests/e2e/test_scene_objects.py::test_arrows_in_scene[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_as_html.py::test_serializer_as_html[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
FAILED tests/e2e/test_uplot_zoom.py::test_x_tuple_range_without_explicit_auto_locks_initial_bounds[chromium] - playwright._impl._errors.TimeoutError: Page.wait_for_function: Timeout 10000ms exceeded.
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
=========== 96 failed, 577 passed, 14 warnings in 168.67s (0:02:48) ============</pre>
