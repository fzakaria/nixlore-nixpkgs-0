From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.13.0 -> 0.13.1
Date: Mon, 19 Oct 2026 15:13:33 +0000
Message-ID: <575997.c6270602686@nixpkgs.nixlore.dev>
In-Reply-To: <575997@nixpkgs.nixlore.dev>
References: <575997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575997#issuecomment-6270602686
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575997`
Commit: `769f826a5247abfb580980cab169cf6778df6b04`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 3 packages failed to build:

- mistral-vibe
- crewai
- ki

  ✅ 38 packages built:

- hatch
- fromager
- gcovr
- python313Packages.comfyui-manager
- anki
- mnemosyne
- python313Packages.crewai-cli
- python313Packages.amazon-ion
- python313Packages.hatch
- python313Packages.kestra
- python313Packages.nox
- python313Packages.perplexityai
- python313Packages.py-build-cmake
- python313Packages.uv
- python314Packages.amazon-ion
- python313Packages.crewai
- python313Packages.ipycanvas
- python313Packages.langchain-perplexity
- python313Packages.bqscales
- python314Packages.crewai-cli
- python314Packages.hatch
- python313Packages.bqplot
- python314Packages.ipycanvas
- python314Packages.kestra
- python314Packages.comfyui-manager
- python314Packages.langchain-perplexity
- python314Packages.perplexityai
- python314Packages.py-build-cmake
- python314Packages.uv
- python314Packages.nox
- uv
- python313Packages.ipydatagrid
- python314Packages.crewai
- python314Packages.bqscales
- python314Packages.bqplot
- python314Packages.ipydatagrid
- servo
- windmill

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 4 packages failed to build:

- mistral-vibe
- ki
- python314Packages.crewai
- python313Packages.crewai

  ✅ 37 packages built:

- hatch
- anki
- gcovr
- fromager
- python313Packages.amazon-ion
- python313Packages.crewai-cli
- python313Packages.hatch
- python313Packages.bqplot
- python313Packages.kestra
- python313Packages.comfyui-manager
- python313Packages.nox
- python313Packages.ipycanvas
- python313Packages.py-build-cmake
- python313Packages.uv
- mnemosyne
- python313Packages.bqscales
- crewai
- python314Packages.comfyui-manager
- python314Packages.crewai-cli
- python314Packages.hatch
- python314Packages.amazon-ion
- python313Packages.ipydatagrid
- python314Packages.kestra
- python314Packages.ipycanvas
- python314Packages.nox
- python313Packages.perplexityai
- python314Packages.perplexityai
- python314Packages.uv
- python314Packages.py-build-cmake
- uv
- python314Packages.bqscales
- python314Packages.bqplot
- python313Packages.langchain-perplexity
- python314Packages.langchain-perplexity
- python314Packages.ipydatagrid
- servo
- windmill

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 3 packages failed to build:

- anki
- mnemosyne
- ki

  ✅ 32 packages built:

- hatch
- gcovr
- python313Packages.amazon-ion
- python313Packages.hatch
- python313Packages.bqscales
- python313Packages.bqplot
- python313Packages.ipydatagrid
- python313Packages.nox
- python313Packages.comfyui-manager
- python313Packages.py-build-cmake
- python313Packages.uv
- fromager
- mistral-vibe
- python314Packages.amazon-ion
- python313Packages.crewai-cli
- python313Packages.perplexityai
- python314Packages.hatch
- python313Packages.langchain-perplexity
- python313Packages.ipycanvas
- python314Packages.ipycanvas
- python314Packages.nox
- python314Packages.perplexityai
- python314Packages.py-build-cmake
- python314Packages.uv
- python314Packages.bqscales
- uv
- python314Packages.bqplot
- python314Packages.ipydatagrid
- python314Packages.crewai-cli
- python314Packages.langchain-perplexity
- python314Packages.comfyui-manager
- servo

---

Error logs: `x86_64-linux`

mistral-vibe
<pre>    ?     ^
    +     2,
    ?     ^
      )

  Full diff:
  - Selection(start=(0, 0), end=(0, 5))
  ?                     ^           ^
  + Selection(start=(0, 2), end=(0, 2))
  ?                     ^           ^
FAILED tests/cli/textual_ui/test_app_server_requests.py::test_retry_command_keeps_separate_assistant_after_reasoning - AssertionError: Timed out waiting for UI state
FAILED tests/cli/test_ui_session_incremental_renderer.py::test_ui_session_incremental_loader_pages_before_initial_snapshot[vibe_config_schema] - AssertionError: Condition was not met within the timeout
FAILED tests/cli/textual_ui/test_app_server_requests.py::test_incomplete_stream_stops_after_two_automatic_retries - AssertionError: Timed out waiting for UI state
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_steer_after_ended_turn_does_not_drop_queue - assert False
FAILED tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help - AssertionError: assert &#x27;If your browser did not open, copy this URL (press c).&#x27; == &#x27;&#x27;

  + If your browser did not open, copy this URL (press c).
FAILED tests/test_ui_rewind.py::test_rewind_arrow_keys_navigate_messages - AssertionError: Timed out waiting for UI state
FAILED tests/test_ui_rewind.py::test_rewind_in_place_persists_in_current_session - AssertionError: Timed out waiting for UI state
=== 16 failed, 10463 passed, 239 skipped, 289 warnings in 120.68s (0:02:00) ====</pre>

crewai
<pre>    created_at=datetime.utcnow(),

lib/crewai/tests/agents/test_agent.py::test_crew_agent_executor_litellm_auth_error
  /build/source/lib/crewai/tests/agents/test_agent.py:2124: DeprecationWarning: CrewAgentExecutor is deprecated and will be removed in a future release.
  Agents inside Crews now use AgentExecutor (crewai.experimental.AgentExecutor) by default.
  To suppress this warning, migrate to AgentExecutor.
    executor = CrewAgentExecutor(

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-cheut3ir&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-7d9nhia5&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utilities/events/test_rw_lock.py::test_multiple_readers_concurrent - assert 4 == 5
==== 1 failed, 3114 passed, 28 skipped, 7320 warnings in 145.23s (0:02:25) =====</pre>

ki
<pre>                if err_filename is not None:
&gt;                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;

/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py:1990: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_integration.py::test_computes_and_stores_md5sum - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_output - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_writes_changes_correctly - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_avoids_unnecessary_merge_conflicts - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_still_works_from_subdirectories - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_handles_unexpectedly_changed_checksums - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_removes_files_deleted_in_remote - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_does_not_duplicate_decks_converted_to_subdecks_of_new_top_level_decks - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_dsl_pull_leaves_no_working_tree_changes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_doesnt_update_collection_hash_unless_merge_succeeds - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_push_doesnt_fail_after_pull - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_push_is_nontrivial_when_pulled_changes_are_reverted - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_push_doesnt_unnecessarily_deduplicate_notetypes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
===== 13 failed, 136 passed, 1 skipped, 2 deselected, 1 xfailed in 16.89s ======</pre>

---

Error logs: `aarch64-linux`

mistral-vibe
<pre>tests/cli/textual_ui/test_message_queue_ui.py: 1 warning
  /build/source/vibe/cli/textual_ui/app.py:2456: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(handler):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
7.43s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
6.89s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.48s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.19s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
6.09s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.73s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.60s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.20s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
5.09s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
5.00s call     tests/onboarding/test_ui_onboarding.py::test_ui_retry_hides_old_sign_in_url_and_uses_fresh_attempt_url
=========================== short test summary info ============================
FAILED tests/cli/test_username.py::test_greeting_shown_after_interval - AssertionError: assert None is not None
 +  where None = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._greeting_message
========= 1 failed, 10477 passed, 239 skipped, 114 warnings in 47.66s ==========</pre>

ki
<pre>                if err_filename is not None:
&gt;                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;

/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/subprocess.py:1990: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_integration.py::test_computes_and_stores_md5sum - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_output - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_writes_changes_correctly - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_avoids_unnecessary_merge_conflicts - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_still_works_from_subdirectories - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_handles_unexpectedly_changed_checksums - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_removes_files_deleted_in_remote - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_does_not_duplicate_decks_converted_to_subdecks_of_new_top_level_decks - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_dsl_pull_leaves_no_working_tree_changes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_pull_doesnt_update_collection_hash_unless_merge_succeeds - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_push_doesnt_fail_after_pull - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_push_is_nontrivial_when_pulled_changes_are_reverted - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
FAILED tests/test_integration.py::test_push_doesnt_unnecessarily_deduplicate_notetypes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;git&#x27;
===== 13 failed, 136 passed, 1 skipped, 2 deselected, 1 xfailed in 30.38s ======</pre>

python314Packages.crewai
<pre>  /build/source/lib/crewai/tests/utilities/test_import_utils.py:60: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/pipmvz1pkb1gilazg5klrkyay85mmmxc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/pipmvz1pkb1gilazg5klrkyay85mmmxc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-ki6hss1o&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/pipmvz1pkb1gilazg5klrkyay85mmmxc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/pipmvz1pkb1gilazg5klrkyay85mmmxc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-ed634uqd&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utilities/events/test_shutdown.py::test_concurrent_access_during_shutdown_flag - AssertionError: assert 10 &lt; 10
FAILED tests/utilities/events/test_shutdown.py::test_async_handlers_complete_before_shutdown_flag - assert 0 == 5
========== 2 failed, 3113 passed, 28 skipped, 6645 warnings in 41.54s ==========</pre>

python313Packages.crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:60: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/w15z30880vddjhaddmmjhlcmqhawb79v-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/w15z30880vddjhaddmmjhlcmqhawb79v-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-7x5cw4ln&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/w15z30880vddjhaddmmjhlcmqhawb79v-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/w15z30880vddjhaddmmjhlcmqhawb79v-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-sm_ulwjd&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utilities/events/test_rw_lock.py::test_multiple_readers_concurrent - assert 4 == 5
========== 1 failed, 3114 passed, 28 skipped, 3365 warnings in 38.30s ==========</pre>
