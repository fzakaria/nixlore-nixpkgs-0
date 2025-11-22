From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chroma-hnswlib: 0.7.6 -> 0.8.2; python3Packages.chromadb: 1.2.2 -> 1.3.5
Date: Sat, 22 Nov 2025 22:27:41 +0000
Message-ID: <464109.c3567097082@nixpkgs.nixlore.dev>
In-Reply-To: <464109@nixpkgs.nixlore.dev>
References: <464109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464109#issuecomment-3567097082
X-GitHub-Login: fabaff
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
<pre>tests/utilities/test_import_utils.py::TestRequire::test_require_missing_module
  /build/source/tests/utilities/test_import_utils.py:27: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require("nonexistent_module_xyz", purpose="testing missing module")

tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/tests/utilities/test_import_utils.py:70: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require("some.nested.module.path", purpose="testing")

tests/knowledge/test_knowledge_storage_integration.py::test_embedding_configuration_flow
  /nix/store/zrcbrrd9kfnm0pd121r6pxkmwd3fqq5f-python3.13-crewai-0.203.1/lib/python3.13/site-packages/crewai/rag/factory.py:30: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(

tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/tests/utilities/test_import_utils.py:61: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require("json", purpose="testing", attr="nonexistent_attr")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/rag/qdrant/test_client.py
=========== 829 passed, 3 skipped, 4283 warnings, 1 error in 17.14s ============</pre>

python312Packages.crewai
<pre>tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /nix/store/cf1r4990dx7irgdd31dsw8hzpb5daq0c-python3.12-crewai-0.203.1/lib/python3.12/site-packages/crewai/utilities/import_utils.py:43: DeprecationWarning: Not needed when using `crewai.utilities.import_utils.import_and_validate_definition`
    raise OptionalDependencyError(

tests/utilities/test_import_utils.py::TestRequire::test_require_with_import_error
  /build/source/tests/utilities/test_import_utils.py:42: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require("some_module", purpose="testing error handling")

tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/tests/utilities/test_import_utils.py:70: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require("some.nested.module.path", purpose="testing")

tests/knowledge/test_knowledge_storage_integration.py::test_embedding_configuration_flow
  /nix/store/cf1r4990dx7irgdd31dsw8hzpb5daq0c-python3.12-crewai-0.203.1/lib/python3.12/site-packages/crewai/rag/factory.py:30: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/rag/qdrant/test_client.py
=========== 829 passed, 3 skipped, 4283 warnings, 1 error in 16.98s ============</pre>
