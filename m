From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-repair: 0.53.0 -> 0.54.2
Date: Thu, 20 Nov 2025 01:51:48 +0000
Message-ID: <463321.c3555408183@nixpkgs.nixlore.dev>
In-Reply-To: <463321@nixpkgs.nixlore.dev>
References: <463321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463321#issuecomment-3555408183
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463321`
Commit: `e06b68989a1387abfc9d8e319fd0bac9b96aad8b`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.crewai
- python312Packages.crewai.dist

  :white_check_mark: 8 packages built:

- json-repair (python313Packages.json-repair)
- json-repair.dist (python313Packages.json-repair.dist)
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.json-repair
- python312Packages.json-repair.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist

---

Error logs: `x86_64-linux`

crewai
<pre>tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/tests/utilities/test_import_utils.py:61: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_missing_module
  /build/source/tests/utilities/test_import_utils.py:27: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;nonexistent_module_xyz&quot;, purpose=&quot;testing missing module&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/tests/utilities/test_import_utils.py:70: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_with_attr
  /build/source/tests/utilities/test_import_utils.py:53: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    loads = require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;loads&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/rag/qdrant/test_client.py
=========== 829 passed, 3 skipped, 1435 warnings, 1 error in 35.37s ============</pre>

python312Packages.crewai
<pre>tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /nix/store/12wz3kn6qlm6ddcx98vrfx07bqk9bc8h-python3.12-crewai-0.203.1/lib/python3.12/site-packages/crewai/utilities/import_utils.py:43: DeprecationWarning: Not needed when using `crewai.utilities.import_utils.import_and_validate_definition`
    raise OptionalDependencyError(

tests/utilities/test_import_utils.py::TestRequire::test_require_missing_module
  /build/source/tests/utilities/test_import_utils.py:27: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;nonexistent_module_xyz&quot;, purpose=&quot;testing missing module&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_with_attr
  /build/source/tests/utilities/test_import_utils.py:53: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    loads = require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;loads&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/tests/utilities/test_import_utils.py:70: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/rag/qdrant/test_client.py
=========== 829 passed, 3 skipped, 1435 warnings, 1 error in 35.82s ============</pre>
