From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.posthog: 6.7.0 -> 7.0.1
Date: Mon, 05 Jan 2026 17:19:01 +0000
Message-ID: <477202.c3711361100@nixpkgs.nixlore.dev>
In-Reply-To: <477202@nixpkgs.nixlore.dev>
References: <477202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477202#issuecomment-3711361100
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477202`
Commit: `444110509e3ee4494f9fb85e5d6da014d748f1b5`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- open-webui
- open-webui.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.jupysql.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist
- python314Packages.ploomber-extension
- python314Packages.ploomber-extension.dist

  :white_check_mark: 44 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- gnome-frog
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python314Packages.posthog
- python314Packages.posthog.dist
- seagoat
- seagoat.dist
- tftui
- tftui.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

atopile
<pre>test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
= 1 failed, 1343 passed, 26 skipped, 21 xfailed, 4 warnings in 106.88s (0:01:46) =</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
= 1 failed, 1343 passed, 26 skipped, 21 xfailed, 4 warnings in 90.66s (0:01:30) =</pre>

python314Packages.ploomber-core
<pre>tests/telemetry/test_telemetry.py:823
  /build/source/tests/telemetry/test_telemetry.py:823: PytestUnknownMarkWarning: Unknown pytest.mark.allow_posthog - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.allow_posthog

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_config.py::test_stores_defaults - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. Did y...
FAILED tests/test_config.py::test_reads_existing - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. Did y...
FAILED tests/test_config.py::test_ignores_extra - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. Did y...
FAILED tests/test_config.py::test_stores_on_update - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. Did y...
FAILED tests/test_config.py::test_uses_default_if_missing - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. Did y...
FAILED tests/test_config.py::test_uses_defaults_if_corrupted[not yaml] - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED tests/test_config.py::test_uses_defaults_if_corrupted[[[]] - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED tests/test_config.py::test_config_with_factory - AttributeError: &#x27;AnotherConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. ...
FAILED tests/test_config.py::test_factory_keeps_existing_values - AttributeError: &#x27;AnotherConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. ...
FAILED tests/test_config.py::test_restores_values_if_wrong_type[content0-42-value] - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED tests/test_config.py::test_restores_values_if_wrong_type[content1-42-value] - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;UserWarning&#x27;&gt;,) were emi...
FAILED tests/test_config.py::test_race_condition - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;
FAILED tests/test_config.py::test_readonly - AttributeError: &#x27;MyConfig&#x27; object has no attribute &#x27;__annotations__&#x27;. Did y...
========== 13 failed, 90 passed, 118 deselected, 2 warnings in 0.42s ===========</pre>
