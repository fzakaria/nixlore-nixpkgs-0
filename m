From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chroma-hnswlib: 0.7.6 -> 0.8.2; python3Packages.chromadb: 1.2.2 -> 1.3.5
Date: Sat, 22 Nov 2025 22:02:39 +0000
Message-ID: <464109.c3567082495@nixpkgs.nixlore.dev>
In-Reply-To: <464109@nixpkgs.nixlore.dev>
References: <464109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464109#issuecomment-3567082495
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464109`
Commit: `5d9624c562083a25170ed1cbc90299bc633f93dd`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.crewai
- python312Packages.crewai.dist

  :white_check_mark: 31 packages built:

- open-webui
- open-webui.dist
- python312Packages.chroma-hnswlib
- python312Packages.chroma-hnswlib.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chroma-hnswlib
- python313Packages.chroma-hnswlib.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

crewai
<pre>tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/tests/utilities/test_import_utils.py:70: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/tests/utilities/test_import_utils.py:61: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_existing_module
  /build/source/tests/utilities/test_import_utils.py:21: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    module = require(&quot;json&quot;, purpose=&quot;testing&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_with_attr
  /build/source/tests/utilities/test_import_utils.py:53: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    loads = require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;loads&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/rag/qdrant/test_client.py
=========== 829 passed, 3 skipped, 4283 warnings, 1 error in 27.21s ============</pre>

python312Packages.crewai
<pre>tests/utilities/test_import_utils.py::TestRequire::test_require_missing_module
  /build/source/tests/utilities/test_import_utils.py:27: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;nonexistent_module_xyz&quot;, purpose=&quot;testing missing module&quot;)

tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/tests/utilities/test_import_utils.py:70: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

tests/knowledge/test_knowledge_storage_integration.py::test_embedding_configuration_flow
  /nix/store/cf1r4990dx7irgdd31dsw8hzpb5daq0c-python3.12-crewai-0.203.1/lib/python3.12/site-packages/crewai/rag/factory.py:30: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(

tests/utilities/test_import_utils.py::TestRequire::test_require_existing_module
  /build/source/tests/utilities/test_import_utils.py:21: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    module = require(&quot;json&quot;, purpose=&quot;testing&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/rag/qdrant/test_client.py
=========== 829 passed, 3 skipped, 4283 warnings, 1 error in 29.43s ============</pre>
