From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tantivy: 0.26.2 -> 0.27.0
Date: Tue, 03 Nov 2026 12:57:55 +0000
Message-ID: <582565.c6604405205@nixpkgs.nixlore.dev>
In-Reply-To: <582565@nixpkgs.nixlore.dev>
References: <582565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582565#issuecomment-6604405205
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582565`
Commit: `b0877871275fb6eebf54f2e3345ad9cf476cab05`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- python314Packages.whoosh-compat
- python313Packages.whoosh-compat
- crewai
- python314Packages.crewai
- python313Packages.crewai
- paperless-ngx

  ✅ 4 packages built:

- python314Packages.tantivy
- python313Packages.tantivy
- python314Packages.lancedb
- python313Packages.lancedb

---
### `aarch64-linux`

  ❌ 6 packages failed to build:

- python314Packages.whoosh-compat
- python313Packages.whoosh-compat
- crewai
- python314Packages.crewai
- python313Packages.crewai
- paperless-ngx

  ✅ 4 packages built:

- python314Packages.tantivy
- python313Packages.tantivy
- python314Packages.lancedb
- python313Packages.lancedb

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- python313Packages.whoosh-compat
- python314Packages.whoosh-compat
- paperless-ngx

  ✅ 4 packages built:

- python313Packages.tantivy
- python314Packages.tantivy
- python313Packages.lancedb
- python314Packages.lancedb

---

Error logs: `x86_64-linux`

python314Packages.whoosh-compat
<pre>FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[and] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x7ffff0802890&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[or] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x7ffff3be26d0&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[phrase-mode] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x7ffff3972350&gt;._json_paths_supported
FAILED tests/emitter/test_kind_matrix.py::test_json_subpath_phrase_slop_and_multitoken - AssertionError: the index.parse_query fallback cannot express slop at all: even a very wide whoosh slop must not recover a transposed-word match (DIVERGENCES.md entry 22); a match here would mean slop is being silently promised but not delivered
assert [1] == []

  Left contains one more item: 1

  Full diff:
  - []
  + [
  +     1,
  + ]
====== 9 failed, 4479 passed, 34 skipped, 16 xfailed in 74.41s (0:01:14) =======</pre>

python313Packages.whoosh-compat
<pre>FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[and] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x7ffff3d62350&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[or] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x7ffff3d62660&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[phrase-mode] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x7ffff3feb380&gt;._json_paths_supported
FAILED tests/emitter/test_kind_matrix.py::test_json_subpath_phrase_slop_and_multitoken - AssertionError: the index.parse_query fallback cannot express slop at all: even a very wide whoosh slop must not recover a transposed-word match (DIVERGENCES.md entry 22); a match here would mean slop is being silently promised but not delivered
assert [1] == []

  Left contains one more item: 1

  Full diff:
  - []
  + [
  +     1,
  + ]
=========== 9 failed, 4479 passed, 34 skipped, 16 xfailed in 54.69s ============</pre>

crewai
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
= 13 failed, 3062 passed, 28 skipped, 7136 warnings, 3 errors in 60.96s (0:01:00) =</pre>

python314Packages.crewai
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/utilities/events/test_async_event_bus.py::test_emit_async_handlers_fire_and_forget - AssertionError: assert 1 == 0
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 14 failed, 3061 passed, 28 skipped, 7133 warnings, 3 errors in 59.25s =====</pre>

python313Packages.crewai
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 13 failed, 3062 passed, 28 skipped, 3805 warnings, 3 errors in 57.45s =====</pre>

---

Error logs: `aarch64-linux`

python314Packages.whoosh-compat
<pre>FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[and] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0xffffc256e890&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[or] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0xfffff38ded60&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[phrase-mode] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0xfffff38a91d0&gt;._json_paths_supported
FAILED tests/emitter/test_kind_matrix.py::test_json_subpath_phrase_slop_and_multitoken - AssertionError: the index.parse_query fallback cannot express slop at all: even a very wide whoosh slop must not recover a transposed-word match (DIVERGENCES.md entry 22); a match here would mean slop is being silently promised but not delivered
assert [1] == []

  Left contains one more item: 1

  Full diff:
  - []
  + [
  +     1,
  + ]
====== 9 failed, 4479 passed, 34 skipped, 16 xfailed in 96.06s (0:01:36) =======</pre>

python313Packages.whoosh-compat
<pre>FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[and] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0xfffff3bdfd90&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[or] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0xfffff3bdf7e0&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[phrase-mode] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0xfffff3bdf070&gt;._json_paths_supported
FAILED tests/emitter/test_kind_matrix.py::test_json_subpath_phrase_slop_and_multitoken - AssertionError: the index.parse_query fallback cannot express slop at all: even a very wide whoosh slop must not recover a transposed-word match (DIVERGENCES.md entry 22); a match here would mean slop is being silently promised but not delivered
assert [1] == []

  Left contains one more item: 1

  Full diff:
  - []
  + [
  +     1,
  + ]
====== 9 failed, 4479 passed, 34 skipped, 16 xfailed in 89.56s (0:01:29) =======</pre>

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
==== 12 failed, 3063 passed, 28 skipped, 6473 warnings, 3 errors in 20.06s =====</pre>

python314Packages.crewai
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
==== 12 failed, 3063 passed, 28 skipped, 6464 warnings, 3 errors in 41.01s =====</pre>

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
==== 12 failed, 3063 passed, 28 skipped, 3187 warnings, 3 errors in 20.10s =====</pre>

---

python313Packages.whoosh-compat
<pre>FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[and] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x10bf3e6d0&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[or] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x10bf3fee0&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[phrase-mode] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x10bf3dd30&gt;._json_paths_supported
FAILED tests/emitter/test_kind_matrix.py::test_json_subpath_phrase_slop_and_multitoken - AssertionError: the index.parse_query fallback cannot express slop at all: even a very wide whoosh slop must not recover a transposed-word match (DIVERGENCES.md entry 22); a match here would mean slop is being silently promised but not delivered
assert [1] == []

  Left contains one more item: 1

  Full diff:
  - []
  + [
  +     1,
  + ]
=========== 9 failed, 4479 passed, 34 skipped, 16 xfailed in 26.72s ============</pre>

python314Packages.whoosh-compat
<pre>FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[and] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x110b5acf0&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[or] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x1083bf9a0&gt;._json_paths_supported
FAILED tests/emitter/test_emit_json.py::test_json_subpath_phrase_fallback_ignores_multitoken[phrase-mode] - assert True is False
 +  where True = _json_paths_supported()
 +    where _json_paths_supported = &lt;whoosh_compat.emitters.tantivy_.TantivyEmitter object at 0x1083955c0&gt;._json_paths_supported
FAILED tests/emitter/test_kind_matrix.py::test_json_subpath_phrase_slop_and_multitoken - AssertionError: the index.parse_query fallback cannot express slop at all: even a very wide whoosh slop must not recover a transposed-word match (DIVERGENCES.md entry 22); a match here would mean slop is being silently promised but not delivered
assert [1] == []

  Left contains one more item: 1

  Full diff:
  - []
  + [
  +     1,
  + ]
=========== 9 failed, 4479 passed, 34 skipped, 16 xfailed in 29.11s ============</pre>
