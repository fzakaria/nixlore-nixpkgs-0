From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa-py: init at 2.12.0-unstable-2026-04-15
Date: Fri, 24 Apr 2026 17:43:10 +0000
Message-ID: <511210.c4315170648@nixpkgs.nixlore.dev>
In-Reply-To: <511210@nixpkgs.nixlore.dev>
References: <511210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511210#issuecomment-4315170648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511210`
Commit: `c61168cd46471ab7dd681344e90d7e4e4f0c25a6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.exa-py
- python314Packages.exa-py.dist

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.exa-py
- python314Packages.exa-py.dist

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python314Packages.exa-py
- python314Packages.exa-py.dist

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python314Packages.exa-py
- python314Packages.exa-py.dist

  :white_check_mark: 2 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist

---

Error logs: `x86_64-linux`

python314Packages.exa-py
<pre>    @pytest.mark.timeout(30)

tests/integration/test_search_integration.py:53
  /build/source/tests/integration/test_search_integration.py:53: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(15)

tests/integration/test_search_integration.py:66
  /build/source/tests/integration/test_search_integration.py:66: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(20)

tests/integration/test_search_integration.py:124
  /build/source/tests/integration/test_search_integration.py:124: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(15)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_list_all_single_page - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_list_all_multiple_pages - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_get_all_returns_list - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
============ 3 failed, 171 passed, 35 skipped, 7 warnings in 6.65s =============</pre>

---

Error logs: `aarch64-linux`

python314Packages.exa-py
<pre>    @pytest.mark.timeout(30)

tests/integration/test_search_integration.py:53
  /build/source/tests/integration/test_search_integration.py:53: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(15)

tests/integration/test_search_integration.py:66
  /build/source/tests/integration/test_search_integration.py:66: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(20)

tests/integration/test_search_integration.py:124
  /build/source/tests/integration/test_search_integration.py:124: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(15)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_list_all_single_page - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_list_all_multiple_pages - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_get_all_returns_list - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
============ 3 failed, 171 passed, 35 skipped, 7 warnings in 4.41s =============</pre>

---

Error logs: `x86_64-darwin`

python314Packages.exa-py
<pre>    @pytest.mark.timeout(30)

tests/integration/test_search_integration.py:53
  /nix/var/nix/builds/nix-45183-1957100051/source/tests/integration/test_search_integration.py:53: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(15)

tests/integration/test_search_integration.py:66
  /nix/var/nix/builds/nix-45183-1957100051/source/tests/integration/test_search_integration.py:66: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(20)

tests/integration/test_search_integration.py:124
  /nix/var/nix/builds/nix-45183-1957100051/source/tests/integration/test_search_integration.py:124: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(15)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_list_all_single_page - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_list_all_multiple_pages - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/unit/test_search_monitors.py::TestAsyncSearchMonitorsListAll::test_get_all_returns_list - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
============ 3 failed, 171 passed, 35 skipped, 7 warnings in 3.04s =============</pre>

---

Error logs: `aarch64-darwin`

python314Packages.exa-py
<pre>tests/unit/test_pydantic_schemas.py::TestSchemaConversion::test_nested_pydantic_model_conversion PASSED [ 23%]
tests/unit/test_pydantic_schemas.py::TestSchemaConversion::test_dict_passthrough PASSED [ 24%]
tests/unit/test_pydantic_schemas.py::TestSchemaConversion::test_legacy_jsonschema_support PASSED [ 24%]
tests/unit/test_pydantic_schemas.py::TestSchemaConversion::test_invalid_type_raises_error PASSED [ 25%]
tests/unit/test_pydantic_schemas.py::TestTypeAnnotations::test_jsonschema_input_accepts_pydantic PASSED [ 25%]
tests/unit/test_pydantic_schemas.py::TestTypeAnnotations::test_backward_compatibility_with_typeddict PASSED [ 26%]
tests/unit/test_pydantic_schemas.py::TestIntegrationMocking::test_summary_with_pydantic_model PASSED [ 26%]
tests/unit/test_pydantic_schemas.py::TestIntegrationMocking::test_answer_with_pydantic_model PASSED [ 27%]
tests/unit/test_search_api.py::test_contentstatus_parsing_offline PASSED [ 27%]
tests/unit/test_search_api.py::test_answerresponse_accepts_dict PASSED   [ 28%]
tests/unit/test_search_api.py::test_search_accepts_user_location_offline PASSED [ 28%]
tests/unit/test_search_api.py::test_search_accepts_additional_queries_offline PASSED [ 29%]
tests/unit/test_search_api.py::test_search_accepts_instant_type_offline PASSED [ 29%]
tests/unit/test_search_api.py::test_search_accepts_deep_reasoning_params_offline PASSED [ 30%]
tests/unit/test_search_api.py::test_search_accepts_output_schema_on_fast_search_offline PASSED [ 30%]
tests/unit/test_search_api.py::test_search_accepts_system_prompt_on_auto_search_offline PASSED [ 31%]
tests/unit/test_search_api.py::test_search_accepts_deep_lite_additional_queries_offline PASSED [ 31%]
tests/unit/test_search_api.py::test_search_rejects_stream_flag_offline PASSED [ 32%]
tests/unit/test_search_api.py::test_stream_search_streams_openai_style_chunks_offline PASSED [ 32%]
tests/unit/test_search_api.py::test_</pre>
