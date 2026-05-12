From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compas: init at 2.15.1
Date: Tue, 12 May 2026 15:47:22 +0000
Message-ID: <519459.c4432298692@nixpkgs.nixlore.dev>
In-Reply-To: <519459@nixpkgs.nixlore.dev>
References: <519459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519459#issuecomment-4432298692
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519459`
Commit: [`a8302fa3397dbb3970ba38d1dbf4b70fd8f05923`](https://github.com/NixOS/nixpkgs/commit/a8302fa3397dbb3970ba38d1dbf4b70fd8f05923) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8302fa3397dbb3970ba38d1dbf4b70fd8f05923..pull/519459/head))
Merge: [`53243b29bd5868831ca3026ace2fc61f1bf3a7b8`](https://github.com/NixOS/nixpkgs/commit/53243b29bd5868831ca3026ace2fc61f1bf3a7b8)

Logs: https://github.com/tetov/nixpkgs-review-gha/actions/runs/25744986641

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.compas
- python313Packages.compas.dist
- python314Packages.compas
- python314Packages.compas.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.compas
- python313Packages.compas.dist
- python314Packages.compas
- python314Packages.compas.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.compas
- python313Packages.compas.dist
- python314Packages.compas
- python314Packages.compas.dist

---

Error logs: `x86_64-darwin`

python313Packages.compas
<pre>  /nix/build/nix-8544-1804417239/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
    class TestData(Data):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/compas/datastructures/test_mesh.py:501: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:523: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:528: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:919: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:970: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:975: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:980: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:991: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:996: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1001: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1006: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1011: euh
FAILED tests/compas/rpc/test_rpc.py::test_basic_rpc_call - compas.rpc.errors.RPCServerError: The server is not available.
FAILED tests/compas/rpc/test_rpc.py::test_switch_package - compas.rpc.errors.RPCServerError: The server is not available.
= 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 70.14s (0:01:10) =</pre>

python314Packages.compas
<pre>  /nix/build/nix-8544-1804417238/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
    class TestData(Data):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/compas/datastructures/test_mesh.py:501: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:523: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:528: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:919: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:970: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:975: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:980: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:991: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:996: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1001: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1006: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1011: euh
FAILED tests/compas/rpc/test_rpc.py::test_basic_rpc_call - compas.rpc.errors.RPCServerError: The server is not available.
FAILED tests/compas/rpc/test_rpc.py::test_switch_package - compas.rpc.errors.RPCServerError: The server is not available.
= 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 71.44s (0:01:11) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.compas
- python313Packages.compas.dist
- python314Packages.compas
- python314Packages.compas.dist

---

Error logs: `aarch64-darwin`

python313Packages.compas
<pre>  /nix/build/nix-4066-1612561380/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
    class TestData(Data):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/compas/datastructures/test_mesh.py:501: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:523: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:528: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:919: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:970: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:975: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:980: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:991: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:996: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1001: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1006: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1011: euh
FAILED tests/compas/rpc/test_rpc.py::test_basic_rpc_call - compas.rpc.errors.RPCServerError: The server is not available.
FAILED tests/compas/rpc/test_rpc.py::test_switch_package - compas.rpc.errors.RPCServerError: The server is not available.
===== 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 54.41s ======</pre>

python314Packages.compas
<pre>  /nix/build/nix-4066-1612561381/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
    class TestData(Data):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/compas/datastructures/test_mesh.py:501: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:523: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:528: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:919: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:970: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:975: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:980: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:991: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:996: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1001: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1006: euh
SKIPPED [1] tests/compas/datastructures/test_mesh.py:1011: euh
FAILED tests/compas/rpc/test_rpc.py::test_basic_rpc_call - compas.rpc.errors.RPCServerError: The server is not available.
FAILED tests/compas/rpc/test_rpc.py::test_switch_package - compas.rpc.errors.RPCServerError: The server is not available.
===== 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 56.30s ======</pre>
