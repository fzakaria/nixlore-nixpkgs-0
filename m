From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-protos: 1.0.421 -> 1.0.424
Date: Fri, 30 Jan 2026 19:41:23 +0000
Message-ID: <483435.c3825413127@nixpkgs.nixlore.dev>
In-Reply-To: <483435@nixpkgs.nixlore.dev>
References: <483435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483435#issuecomment-3825413127
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483435`
Commit: `25143643431e8bfda6260ab29cc1aacb914fa618`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python314Packages.dbt-adapters
- python314Packages.dbt-adapters.dist
- python314Packages.dbt-bigquery
- python314Packages.dbt-bigquery.dist
- python314Packages.dbt-common
- python314Packages.dbt-common.dist
- python314Packages.dbt-core
- python314Packages.dbt-core.dist
- python314Packages.dbt-postgres
- python314Packages.dbt-postgres.dist
- python314Packages.dbt-redshift
- python314Packages.dbt-redshift.dist
- python314Packages.dbt-snowflake
- python314Packages.dbt-snowflake.dist

  :white_check_mark: 18 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-protos
- python313Packages.dbt-protos.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python314Packages.dbt-protos
- python314Packages.dbt-protos.dist

---

Error logs: `x86_64-linux`

python314Packages.dbt-common
<pre>  /nix/store/d05gn48p5rllcpz206n0hpzrnhliij2j-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with open(path.join(path.dirname(__file__), &#x27;VERSION&#x27;),

tests/unit/test_record.py:22: 16 warnings
  /build/source/tests/unit/test_record.py:22: PytestCollectionWarning: cannot collect test class &#x27;TestRecordParams&#x27; because it has a __init__ constructor (from: tests/unit/test_record.py)
    @dataclasses.dataclass

tests/unit/test_record.py:29: 16 warnings
  /build/source/tests/unit/test_record.py:29: PytestCollectionWarning: cannot collect test class &#x27;TestRecordResult&#x27; because it has a __init__ constructor (from: tests/unit/test_record.py)
    @dataclasses.dataclass

tests/unit/test_record.py:34: 16 warnings
  /build/source/tests/unit/test_record.py:34: PytestCollectionWarning: cannot collect test class &#x27;TestRecord&#x27; because it has a __init__ constructor (from: tests/unit/test_record.py)
    @Recorder.register_record_type

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_record.py::test_recorded_function_with_override_and_additional_optional_fields - assert 5 == 6
FAILED tests/unit/test_record.py::test_recorded_function_with_override_and_additional_fields - KeyError: &#x27;TestAutoRecord&#x27;
============ 2 failed, 238 passed, 1 skipped, 64 warnings in 7.49s =============</pre>
