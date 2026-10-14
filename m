From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai-{core,cli}: 1.15.23 -> 1.15.45
Date: Wed, 14 Oct 2026 19:41:12 +0000
Message-ID: <565450.c6176807521@nixpkgs.nixlore.dev>
In-Reply-To: <565450@nixpkgs.nixlore.dev>
References: <565450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565450#issuecomment-6176807521
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565450`
Commit: `3add1b84370600926ec992f993d43942d8d7a0d5`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- crewai
- python313Packages.crewai
- python314Packages.crewai

  ✅ 4 packages built:

- python314Packages.crewai-core
- python313Packages.crewai-core
- python314Packages.crewai-cli
- python313Packages.crewai-cli

---

Error logs: `x86_64-linux`

crewai
<pre>
lib/crewai/tests/tools/test_tool_failure.py::TestFailuresAreNotCached::test_repeated_failures_are_recorded_once_each
  /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/re/_parser.py:172: RuntimeWarning: coroutine &#x27;AsyncTool._run&#x27; was never awaited
    def __setitem__(self, index, code):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-k346ca8g&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-721sqb2x&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/project/test_json_loader.py::TestResolveTools::test_platform_tool_refs_materialize_multiple_application_tools - ModuleNotFoundError: No module named &#x27;crewai_tools&#x27;
FAILED tests/project/test_json_loader.py::TestResolveTools::test_platform_tool_discovery_errors_are_json_project_errors - ModuleNotFoundError: No module named &#x27;crewai_tools&#x27;
==== 2 failed, 3258 passed, 28 skipped, 6707 warnings in 132.80s (0:02:12) =====</pre>

python313Packages.crewai
<pre>lib/crewai/tests/test_project.py::test_crew_memoization
lib/crewai/tests/test_project.py::test_task_guardrail
lib/crewai/tests/test_project.py::test_crew_name
  /nix/store/gzzh8i0dh8wb67sgn9fcqp5in013b5pa-python3.13-crewai-1.15.23/lib/python3.13/site-packages/crewai/agent/core.py:434: DeprecationWarning: function_calling_llm is deprecated and will be removed in a future release.
    self.function_calling_llm = create_llm(self.function_calling_llm)

../../../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-t37g9roo&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-nmg1zzmc&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/project/test_json_loader.py::TestResolveTools::test_platform_tool_refs_materialize_multiple_application_tools - ModuleNotFoundError: No module named &#x27;crewai_tools&#x27;
FAILED tests/project/test_json_loader.py::TestResolveTools::test_platform_tool_discovery_errors_are_json_project_errors - ModuleNotFoundError: No module named &#x27;crewai_tools&#x27;
FAILED tests/test_flow_conversation.py::TestConversationalFlow::test_conversational_turn_emits_message_and_route_events - AssertionError: assert [(&#x27;assistant&#x27;... &#x27;just chat&#x27;)] == [(&#x27;user&#x27;, &#x27;ju...&#x27;h...
========== 3 failed, 3257 passed, 28 skipped, 3400 warnings in 51.81s ==========</pre>

python314Packages.crewai
<pre>  /build/source/lib/crewai/tests/utilities/test_import_utils.py:60: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-z5lf2b1y&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-t8sxhxpn&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/project/test_json_loader.py::TestResolveTools::test_platform_tool_refs_materialize_multiple_application_tools - ModuleNotFoundError: No module named &#x27;crewai_tools&#x27;
FAILED tests/project/test_json_loader.py::TestResolveTools::test_platform_tool_discovery_errors_are_json_project_errors - ModuleNotFoundError: No module named &#x27;crewai_tools&#x27;
==== 2 failed, 3258 passed, 28 skipped, 6712 warnings in 129.99s (0:02:09) =====</pre>
