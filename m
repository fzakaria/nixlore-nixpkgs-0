From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-protos: 1.0.434 -> 1.0.455
Date: Mon, 06 Apr 2026 21:49:51 +0000
Message-ID: <498517.c4195204553@nixpkgs.nixlore.dev>
In-Reply-To: <498517@nixpkgs.nixlore.dev>
References: <498517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498517#issuecomment-4195204553
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498517`
Commit: `37d7459378acfdfb745f80520c84d2ba34db41db`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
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

  :white_check_mark: 16 packages built:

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
- python314Packages.dbt-protos
- python314Packages.dbt-protos.dist

---

Error logs: `x86_64-linux`

python314Packages.dbt-common
<pre>E       KeyError: &#x27;TestAutoRecord&#x27;

tests/unit/test_record.py:319: KeyError
=============================== warnings summary ===============================
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
../../nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19
  /nix/store/nba4n9fc48asafg1bd773amcyrhi2bng-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with open(path.join(path.dirname(__file__), &#x27;VERSION&#x27;),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_record.py::test_recorded_function_with_override_and_additional_optional_fields - assert 5 == 6
FAILED tests/unit/test_record.py::test_recorded_function_with_override_and_additional_fields - KeyError: &#x27;TestAutoRecord&#x27;
============ 2 failed, 240 passed, 2 skipped, 8 warnings in 16.18s =============</pre>
