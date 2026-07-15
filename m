From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiceberg: allow rich 15
Date: Wed, 15 Jul 2026 00:34:41 +0000
Message-ID: <542007.c4975507580@nixpkgs.nixlore.dev>
In-Reply-To: <542007@nixpkgs.nixlore.dev>
References: <542007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542007#issuecomment-4975507580
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542007 --checkout commit`
Commit: `8890d563486b4fbd8c71c384f6dfa1fb001b0574`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- exegol
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase

  :white_check_mark: 3 packages built:

- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase

---

exegol
<pre> - Adding exegol/utils/__init__.py -&gt; exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -&gt; exegol/utils/argParse.py
 - Adding exegol/utils/docs/eula.md -&gt; exegol/utils/docs/eula.md
 - Adding exegol/utils/imgsync/ImageScriptSync.py -&gt; exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -&gt; exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -&gt; exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -&gt; exegol/utils/imgsync/spawn.sh
 - Adding exegol-5.1.10.dist-info/RECORD -&gt; exegol-5.1.10.dist-info/RECORD
Successfully built exegol-5.1.10-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/7wqb3lpmxwlpxd1a2ky4zggpyg/source/dist /nix/var/nix/b/7wqb3lpmxwlpxd1a2ky4zggpyg/source
Unpacking to: unpacked/exegol-5.1.10...OK
Repacking wheel as ./exegol-5.1.10-py3-none-any.whl...OK
/nix/var/nix/b/7wqb3lpmxwlpxd1a2ky4zggpyg/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-5.1.10-py3-none-any.whl
  - pydantic~=2.12.4 not satisfied by version 2.13.4</pre>

python313Packages.pyiceberg
<pre>ERROR tests/catalog/test_glue.py::test_drop_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_non_empty_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_namespace_that_contains_non_iceberg_tables - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_non_exist_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_non_exist_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_update_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_empty_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_default_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_update_namespace_properties_overlap_update_removal - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_table_update_schema - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_table_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_append_table_snapshot_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_overwrite_table_snapshot_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_create_table_transaction[1] - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_create_table_transaction[2] - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_table_exists - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_register_table_with_given_location - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_glue_endpoint_override - OSError: [Errno 48] Address already in use
========= 3435 passed, 4 skipped, 111 deselected, 80 errors in 32.29s ==========</pre>
