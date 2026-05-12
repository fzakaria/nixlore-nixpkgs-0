From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compas: init at 2.15.1
Date: Tue, 12 May 2026 18:12:20 +0000
Message-ID: <519459.c4433391631@nixpkgs.nixlore.dev>
In-Reply-To: <519459@nixpkgs.nixlore.dev>
References: <519459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519459#issuecomment-4433391631
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519459`
Commit: [`3804016262dabc629b1a14af403c489b80c09cea`](https://github.com/NixOS/nixpkgs/commit/3804016262dabc629b1a14af403c489b80c09cea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3804016262dabc629b1a14af403c489b80c09cea..pull/519459/head))
Merge: [`78e65ff8e6bfc0245c5026e1375cc122e1288180`](https://github.com/NixOS/nixpkgs/commit/78e65ff8e6bfc0245c5026e1375cc122e1288180)

Logs: https://github.com/tetov/nixpkgs-review-gha/actions/runs/25752684996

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
<pre>  /nix/build/nix-21148-695227594/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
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
= 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 63.13s (0:01:03) =</pre>

python314Packages.compas
<pre>  /nix/build/nix-21148-695227593/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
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
= 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 66.04s (0:01:06) =</pre>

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
<pre>  /nix/build/nix-4676-780167682/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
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
= 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 60.22s (0:01:00) =</pre>

python314Packages.compas
<pre>  /nix/build/nix-4676-780167683/source/tests/compas/data/test_copy.py:4: PytestCollectionWarning: cannot collect test class &#x27;TestData&#x27; because it has a __init__ constructor (from: tests/compas/data/test_copy.py)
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
= 2 failed, 994 passed, 12 skipped, 3 deselected, 1 warning in 63.84s (0:01:03) =</pre>
