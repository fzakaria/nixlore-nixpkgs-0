From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-common: unpin protobuf
Date: Wed, 18 Mar 2026 16:04:58 +0000
Message-ID: <500900.c4083723751@nixpkgs.nixlore.dev>
In-Reply-To: <500900@nixpkgs.nixlore.dev>
References: <500900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500900#issuecomment-4083723751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500900`
Commit: `1b8d6c39431eb9403c692da318acd21ef25a7497`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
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

  :white_check_mark: 10 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist

---

Error logs: `x86_64-linux`

python314Packages.dbt-common
<pre>            def test_func(self, a: int) -&gt; int:
                return 2 * a

        class RecordableSubclass(Recordable):
            def test_func(self, a: int) -&gt; int:
                return 3 * a

        class RecordableSubSubclass(RecordableSubclass):
            def test_func(self, a: int, b: int) -&gt; int:  # type: ignore
                return (4 * a) + b

        rs = RecordableSubSubclass()

        rs.test_func(1, 2)

&gt;       assert recorder._records_by_type[&quot;TestAutoRecord&quot;][-1].params.a == 1
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;TestAutoRecord&#x27;

tests/unit/test_record.py:319: KeyError</pre>
