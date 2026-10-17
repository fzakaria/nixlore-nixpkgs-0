From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Sat, 17 Oct 2026 00:14:59 +0000
Message-ID: <569784.c6227196960@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6227196960
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569784`
Commit: `7ef9e5f99ec0780d22d214015f68a58cc4398ec6`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- headroom

---

headroom
<pre>  /nix/store/yjk40m6h7acfbm6rixl4gmybrhgl031y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_responses_subpath_backend_api_responses__sub_path__get for function backend_api_responses_subpath at /nix/var/nix/builds/nix-78124-3702820376/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/yjk40m6h7acfbm6rixl4gmybrhgl031y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_codex_responses_subpath_backend_api_codex_responses__sub_path__get for function backend_api_codex_responses_subpath at /nix/var/nix/builds/nix-78124-3702820376/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/yjk40m6h7acfbm6rixl4gmybrhgl031y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID passthrough__path__get for function passthrough at /nix/var/nix/builds/nix-78124-3702820376/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_content_router_ml_stage_deadline.py::test_non_ml_prework_does_not_consume_the_ml_budget - assert 0.36913387617096305 == 0.1 ± 0.05
FAILED tests/test_content_router_ml_stage_deadline.py::test_cold_remote_call_is_bounded_as_a_whole_by_the_ml_budget - AssertionError: remote ML ran 0.352s against a 0.2s budget
FAILED tests/test_content_router_ml_stage_deadline.py::test_saturated_remote_calls_fail_open_without_queueing_their_payloads - AssertionError: saturated call took 0.208s against a 60 ms cap
FAILED tests/test_content_router_ml_stage_deadline.py::test_slow_drip_response_is_cut_off_at_an_absolute_deadline - assert (720429.956697791 - 720429.606362083) &lt; (0.2 + 0.1)
FAILED tests/test_content_router_single_item_deadline.py::test_single_cache_miss_deadline_starts_before_kompress_load - AssertionError: assert &#x27;failing open via PASSTHROUGH&#x27; in &#x27;WARNING  headroom...
= 5 failed, 16467 passed, 540 skipped, 61 deselected, 5647 warnings in 1275.30s (0:21:15) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
