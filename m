From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.13.5 -> 0.13.7
Date: Fri, 06 Nov 2026 23:22:02 +0000
Message-ID: <584121.c6698350743@nixpkgs.nixlore.dev>
In-Reply-To: <584121@nixpkgs.nixlore.dev>
References: <584121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584121#issuecomment-6698350743
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584121`
Commit: `89e422b84355e80cfcf03f88541fa5062c261562`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 4 packages failed to build:

- mistral-vibe
- crewai
- python313Packages.crewai
- python314Packages.crewai

  ✅ 37 packages built:

- anki
- hatch
- python313Packages.crewai-cli
- gcovr
- python313Packages.hatch
- mnemosyne
- python313Packages.ipycanvas
- python313Packages.nox
- ki-ng
- python313Packages.uv
- python313Packages.amazon-ion
- python313Packages.kestra
- python313Packages.py-build-cmake
- fromager
- python313Packages.comfyui-manager
- python314Packages.crewai-cli
- python313Packages.bqscales
- python313Packages.perplexityai
- python314Packages.amazon-ion
- python314Packages.nox
- python314Packages.perplexityai
- python314Packages.py-build-cmake
- python314Packages.uv
- python313Packages.bqplot
- uv
- python314Packages.hatch
- python314Packages.comfyui-manager
- python314Packages.bqscales
- python313Packages.langchain-perplexity
- python314Packages.bqplot
- python314Packages.kestra
- python314Packages.ipycanvas
- python314Packages.langchain-perplexity
- python313Packages.ipydatagrid
- python314Packages.ipydatagrid
- servo
- windmill

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 3 packages failed to build:

- python313Packages.crewai
- python314Packages.crewai
- crewai

  ✅ 38 packages built:

- gcovr
- python313Packages.crewai-cli
- fromager
- hatch
- python313Packages.uv
- python313Packages.py-build-cmake
- python313Packages.hatch
- python313Packages.langchain-perplexity
- python313Packages.nox
- python313Packages.perplexityai
- python313Packages.comfyui-manager
- python314Packages.hatch
- python314Packages.ipycanvas
- python313Packages.amazon-ion
- python313Packages.kestra
- python314Packages.nox
- python313Packages.ipycanvas
- python314Packages.crewai-cli
- python314Packages.uv
- python314Packages.py-build-cmake
- uv
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.amazon-ion
- python314Packages.kestra
- python314Packages.perplexityai
- python314Packages.langchain-perplexity
- python313Packages.bqscales
- python313Packages.bqplot
- python314Packages.ipydatagrid
- python313Packages.ipydatagrid
- python314Packages.comfyui-manager
- anki
- ki-ng
- mistral-vibe
- servo
- mnemosyne
- windmill

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 3 packages failed to build:

- anki
- ki-ng
- mnemosyne

  ✅ 32 packages built:

- python313Packages.uv
- hatch
- python314Packages.hatch
- python313Packages.hatch
- python313Packages.comfyui-manager
- python314Packages.crewai-cli
- python314Packages.bqscales
- python314Packages.comfyui-manager
- python313Packages.ipycanvas
- python314Packages.uv
- python314Packages.nox
- uv
- python313Packages.crewai-cli
- python314Packages.ipycanvas
- python314Packages.py-build-cmake
- gcovr
- python313Packages.bqscales
- python313Packages.nox
- python313Packages.perplexityai
- python313Packages.langchain-perplexity
- python313Packages.py-build-cmake
- fromager
- python314Packages.amazon-ion
- python314Packages.bqplot
- python314Packages.perplexityai
- python314Packages.langchain-perplexity
- python313Packages.amazon-ion
- python313Packages.bqplot
- python313Packages.ipydatagrid
- python314Packages.ipydatagrid
- mistral-vibe
- servo

---

Error logs: `x86_64-linux`

mistral-vibe
<pre>
tests/core/agents/test_default_orchestrator.py::test_build_default_orchestrator_uses_standard_layer_priority
  /build/source/tests/core/agents/test_default_orchestrator.py:127: DeprecationWarning: Ignored by Unified execution; remove this setting from your config.
    assert orchestrator.config.displayed_workdir == &quot;patched&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
815.99s call     tests/app_server/test_unified_harness_backend_adapter.py::test_unified_session_keeps_its_project_stamp_and_forks_inherit_it
299.99s call     tests/app_server/test_unified_harness_backend_adapter.py::test_unified_session_started_without_a_project_stays_unstamped
272.04s call     tests/app_server/test_unified_harness_backend_adapter.py::test_resumed_unified_fork_keeps_root_affinity
271.94s call     tests/app_server/test_unified_harness_backend_adapter.py::test_unified_list_filters_use_stored_cwd_and_fork_lineage
18.27s call     tests/e2e/test_programmatic_agent_socket.py::test_a_resumed_run_stops_at_its_own_deadline[_look_up_finish_then_look_up_again]@subprocess_cli
14.28s call     tests/app_server/test_sandbox_processes.py::test_background_processes_answer_the_model_alike_on_the_host_and_in_a_sandbox
10.37s call     tests/e2e/test_programmatic_headless_contract.py::test_time_limit_stops_the_turn_and_its_tool_and_exits_three[_long_tool_call_then_text]@subprocess_cli
9.05s call     tests/e2e/test_programmatic_agent_socket.py::test_a_command_the_server_stops_leaves_no_process_behind[_sleep_in_the_background_then_finish]@subprocess_cli
6.60s call     tests/e2e/test_programmatic_agent_socket.py::test_a_tool_call_runs_in_the_sandbox_not_the_host_directory[_write_a_marker_then_finish]@subprocess_cli
6.17s call     tests/app_server/test_unified_harness_backend_adapter.py::test_unified_lease_subscription_reports_held_sessions_then_changes
=========================== short test summary info ============================
FAILED tests/app_server/backend_contract/test_persistence.py::test_in_place_rewind_preserves_identity_and_truncates_public_history[session_api] - RuntimeError: A turn is already running
==== 1 failed, 10806 passed, 53 skipped, 1861 warnings in 898.67s (0:14:58) ====</pre>

crewai
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
= 13 failed, 3062 passed, 28 skipped, 7133 warnings, 3 errors in 63.50s (0:01:03) =</pre>

python313Packages.crewai
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 13 failed, 3062 passed, 28 skipped, 3823 warnings, 3 errors in 58.78s =====</pre>

python314Packages.crewai
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
= 13 failed, 3062 passed, 28 skipped, 7118 warnings, 3 errors in 62.32s (0:01:02) =</pre>

---

Error logs: `aarch64-linux`

python313Packages.crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/r83hd...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 3190 warnings, 3 errors in 36.27s =====</pre>

python314Packages.crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 6342 warnings, 3 errors in 52.01s =====</pre>

crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/wysl0...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 6467 warnings, 3 errors in 22.72s =====</pre>
