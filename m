From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: init at 0.175.0
Date: Tue, 02 Sep 2025 13:51:03 +0000
Message-ID: <439443.c3245441846@nixpkgs.nixlore.dev>
In-Reply-To: <439443@nixpkgs.nixlore.dev>
References: <439443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439443#issuecomment-3245441846
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439443`
Commit: [`bf8fe84254a57df5d38cdc64e43c52e5cbf27710`](https://github.com/NixOS/nixpkgs/commit/bf8fe84254a57df5d38cdc64e43c52e5cbf27710) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf8fe84254a57df5d38cdc64e43c52e5cbf27710..pull/439443/head))
Merge: [`3a2c03aed68e311dab8b72a35a7bad9e9c4224da`](https://github.com/NixOS/nixpkgs/commit/3a2c03aed68e311dab8b72a35a7bad9e9c4224da)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17403859878

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.crewai
- python312Packages.crewai.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.crewai
- python312Packages.crewai.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.crewai
- python312Packages.crewai.dist

---

Error logs: `x86_64-darwin`

crewai
<pre>    from crewai.rag.config.types import RagConfigType
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/config/types.py&quot;, line 18, in &lt;module&gt;
    from crewai.rag.chromadb.config import ChromaDBConfig
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/chromadb/config.py&quot;, line 12, in &lt;module&gt;
    from crewai.rag.chromadb.constants import (
    ...&lt;3 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/chromadb/constants.py&quot;, line 10, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = os.path.join(db_storage_path(), &quot;chromadb&quot;)
                                                    ~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/utilities/paths.py&quot;, line 18, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;/var/empty/Library&#x27;</pre>

python312Packages.crewai
<pre>  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/knowledge/source/base_knowledge_source.py&quot;, line 7, in &lt;module&gt;
    from crewai.knowledge.storage.knowledge_storage import KnowledgeStorage
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/knowledge/storage/knowledge_storage.py&quot;, line 17, in &lt;module&gt;
    from crewai.rag.embeddings.configurator import EmbeddingConfigurator
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/__init__.py&quot;, line 8, in &lt;module&gt;
    from crewai.rag.config.types import RagConfigType
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/config/types.py&quot;, line 18, in &lt;module&gt;
    from crewai.rag.chromadb.config import ChromaDBConfig
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/chromadb/config.py&quot;, line 12, in &lt;module&gt;
    from crewai.rag.chromadb.constants import (
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/chromadb/constants.py&quot;, line 10, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = os.path.join(db_storage_path(), &quot;chromadb&quot;)
                                                    ^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/utilities/paths.py&quot;, line 18, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
  File &quot;{{storeDir}}/lib/python3.12/pathlib.py&quot;, line 1315, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
  File &quot;{{storeDir}}/lib/python3.12/pathlib.py&quot;, line 1311, in mkdir
    os.mkdir(self, mode)
PermissionError: [Errno 13] Permission denied: &#x27;/var/empty/Library&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.crewai
- python312Packages.crewai.dist

---

Error logs: `aarch64-darwin`

crewai
<pre>    from crewai.rag.config.types import RagConfigType
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/config/types.py&quot;, line 18, in &lt;module&gt;
    from crewai.rag.chromadb.config import ChromaDBConfig
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/chromadb/config.py&quot;, line 12, in &lt;module&gt;
    from crewai.rag.chromadb.constants import (
    ...&lt;3 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/chromadb/constants.py&quot;, line 10, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = os.path.join(db_storage_path(), &quot;chromadb&quot;)
                                                    ~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/utilities/paths.py&quot;, line 18, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;/var/empty/Library&#x27;</pre>

python312Packages.crewai
<pre>  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/knowledge/source/base_knowledge_source.py&quot;, line 7, in &lt;module&gt;
    from crewai.knowledge.storage.knowledge_storage import KnowledgeStorage
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/knowledge/storage/knowledge_storage.py&quot;, line 17, in &lt;module&gt;
    from crewai.rag.embeddings.configurator import EmbeddingConfigurator
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/__init__.py&quot;, line 8, in &lt;module&gt;
    from crewai.rag.config.types import RagConfigType
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/config/types.py&quot;, line 18, in &lt;module&gt;
    from crewai.rag.chromadb.config import ChromaDBConfig
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/chromadb/config.py&quot;, line 12, in &lt;module&gt;
    from crewai.rag.chromadb.constants import (
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/rag/chromadb/constants.py&quot;, line 10, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = os.path.join(db_storage_path(), &quot;chromadb&quot;)
                                                    ^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.12/site-packages/crewai/utilities/paths.py&quot;, line 18, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
  File &quot;{{storeDir}}/lib/python3.12/pathlib.py&quot;, line 1315, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
  File &quot;{{storeDir}}/lib/python3.12/pathlib.py&quot;, line 1311, in mkdir
    os.mkdir(self, mode)
PermissionError: [Errno 13] Permission denied: &#x27;/var/empty/Library&#x27;</pre>
