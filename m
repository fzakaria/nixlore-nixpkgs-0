From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.neo4j: 5.28.2 -> 6.0.2
Date: Sat, 04 Oct 2025 18:16:29 +0000
Message-ID: <448369.c3368457557@nixpkgs.nixlore.dev>
In-Reply-To: <448369@nixpkgs.nixlore.dev>
References: <448369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448369#issuecomment-3368457557
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448369`
Commit: [`1b1761f716c6a887a11988e3d65918b77b1a998c`](https://github.com/NixOS/nixpkgs/commit/1b1761f716c6a887a11988e3d65918b77b1a998c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b1761f716c6a887a11988e3d65918b77b1a998c..pull/448369/head))
Merge: [`0ec374926fe39038bcb200c8fdfad17ab599e4ec`](https://github.com/NixOS/nixpkgs/commit/0ec374926fe39038bcb200c8fdfad17ab599e4ec)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245446725

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- knowsmore
- knowsmore.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist

  :white_check_mark: 10 packages built:

- ad-miner
- ad-miner.dist
- autobloody
- autobloody.dist
- netexec
- netexec.dist
- python312Packages.neo4j
- python312Packages.neo4j.dist
- python313Packages.neo4j
- python313Packages.neo4j.dist

---

Error logs: `x86_64-linux`

knowsmore
<pre>[!]    Traceback (most recent call last):
[!]    File &quot;/build/source/tests/tests_bh.py&quot;, line 22, in test_create_db
[!]        o.main()
[!]        ~~~~~~^^
[!]    File &quot;/build/source/knowsmore/knowsmore.py&quot;, line 27, in main
[!]        self.run()
[!]        ~~~~~~~~^^
[!]    File &quot;/build/source/knowsmore/knowsmore.py&quot;, line 65, in run
[!]        raise e
[!]    File &quot;/build/source/knowsmore/knowsmore.py&quot;, line 62, in run
[!]        Configuration.module.run()
[!]        ^^^^^^^^^^^^^^^^^^^^^^^^
[!]    AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;run&#x27;

[!] Exiting

=========================== short test summary info ============================
FAILED tests/tests.py::test_create_db - assert False
FAILED tests/tests_bh.py::test_create_db - assert False
==================== 2 failed, 2 passed in 92.25s (0:01:32) ====================</pre>

python313Packages.llama-index-graph-stores-neo4j
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
  - neo4j&lt;6,&gt;=5.16.0 not satisfied by version 6.0.dev0</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- knowsmore
- knowsmore.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist

  :white_check_mark: 10 packages built:

- ad-miner
- ad-miner.dist
- autobloody
- autobloody.dist
- netexec
- netexec.dist
- python312Packages.neo4j
- python312Packages.neo4j.dist
- python313Packages.neo4j
- python313Packages.neo4j.dist

---

Error logs: `aarch64-linux`

knowsmore
<pre>[!]    Traceback (most recent call last):
[!]    File &quot;/build/source/tests/tests_bh.py&quot;, line 22, in test_create_db
[!]        o.main()
[!]        ~~~~~~^^
[!]    File &quot;/build/source/knowsmore/knowsmore.py&quot;, line 27, in main
[!]        self.run()
[!]        ~~~~~~~~^^
[!]    File &quot;/build/source/knowsmore/knowsmore.py&quot;, line 65, in run
[!]        raise e
[!]    File &quot;/build/source/knowsmore/knowsmore.py&quot;, line 62, in run
[!]        Configuration.module.run()
[!]        ^^^^^^^^^^^^^^^^^^^^^^^^
[!]    AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;run&#x27;

[!] Exiting

=========================== short test summary info ============================
FAILED tests/tests.py::test_create_db - assert False
FAILED tests/tests_bh.py::test_create_db - assert False
========================= 2 failed, 2 passed in 27.44s =========================</pre>

python312Packages.llama-index-graph-stores-neo4j
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
  - neo4j&lt;6,&gt;=5.16.0 not satisfied by version 6.0.dev0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist

  :white_check_mark: 8 packages built:

- ad-miner
- ad-miner.dist
- autobloody
- autobloody.dist
- python312Packages.neo4j
- python312Packages.neo4j.dist
- python313Packages.neo4j
- python313Packages.neo4j.dist

---

Error logs: `x86_64-darwin`

python312Packages.llama-index-graph-stores-neo4j
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
  - neo4j&lt;6,&gt;=5.16.0 not satisfied by version 6.0.dev0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist

  :white_check_mark: 8 packages built:

- ad-miner
- ad-miner.dist
- autobloody
- autobloody.dist
- python312Packages.neo4j
- python312Packages.neo4j.dist
- python313Packages.neo4j
- python313Packages.neo4j.dist

---

Error logs: `aarch64-darwin`

python312Packages.llama-index-graph-stores-neo4j
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_graph_stores_neo4j-0.5.1-py3-none-any.whl
  - neo4j&lt;6,&gt;=5.16.0 not satisfied by version 6.0.dev0</pre>
