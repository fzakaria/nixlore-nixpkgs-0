From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.33.0 -> 3.35.0
Date: Mon, 07 Dec 2026 17:35:58 +0000
Message-ID: <593471.c7490604442@nixpkgs.nixlore.dev>
In-Reply-To: <593471@nixpkgs.nixlore.dev>
References: <593471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593471#issuecomment-7490604442
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593471 --checkout commit`
Commit: `b3fa898957e4f5fc60026b89930be09926ce5676`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- snowflake-cli

---

snowflake-cli
<pre>  /nix/store/1abfh96s82sddz6wdh6cqn5vnbap9v8c-python3.14-snowflake-connector-python-4.8.1/lib/python3.14/site-packages/snowflake/connector/__init__.py:64: DeprecationWarning: The &#x27;insecure_mode&#x27; connection property is deprecated. Please use &#x27;disable_ocsp_checks&#x27; instead
    return SnowflakeConnection(**kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
361 snapshots passed. 9 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/dbt/test_exclusions.py::test_gitignore_matches_git[case-sensitive] - AssertionError: assert set() == {&#x27;foo&#x27;}

  Extra items in the right set:
  &#x27;foo&#x27;

  Full diff:
  + set()
  - {
  -     &#x27;foo&#x27;,
  - }
= 1 failed, 11627 passed, 91 skipped, 1 xfailed, 378658 warnings in 268.48s (0:04:28) =</pre>
