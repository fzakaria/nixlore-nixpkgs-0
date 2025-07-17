From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pgvector: temporarily disable checkPhase
Date: Thu, 17 Jul 2025 12:43:55 +0000
Message-ID: <426048.c3083934068@nixpkgs.nixlore.dev>
In-Reply-To: <426048@nixpkgs.nixlore.dev>
References: <426048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426048#issuecomment-3083934068
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426048 --skip-package-regex .*private-gpt.*`
Commit: `39767f902ebfc8ecd9722ee085cad51e0100aac7`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 10 packages built:

- open-webui
- open-webui.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 8 packages built:

- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- open-webui
- open-webui.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist

---

Error logs: `x86_64-linux`

python312Packages.langgraph-checkpoint-postgres
<pre>checking for references to /build/ in /nix/store/4wv2sxdfbin29218blmlnh86illnd3qw-python3.12-langgraph-checkpoint-postgres-2.0.21-dist...
patching script interpreter paths in /nix/store/4wv2sxdfbin29218blmlnh86illnd3qw-python3.12-langgraph-checkpoint-postgres-2.0.21-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: langgraph.checkpoint.postgres
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python313Packages.langgraph-checkpoint-postgres
<pre>checking for references to /build/ in /nix/store/9xpqa804sngaal57i46y4qhrjgq19lcl-python3.13-langgraph-checkpoint-postgres-2.0.21-dist...
patching script interpreter paths in /nix/store/9xpqa804sngaal57i46y4qhrjgq19lcl-python3.13-langgraph-checkpoint-postgres-2.0.21-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: langgraph.checkpoint.postgres
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

---

Error logs: `aarch64-linux`

python312Packages.langgraph-checkpoint-postgres
<pre>checking for references to /build/ in /nix/store/zfhm3wm716sa5pwxw867jnlgnnk461dq-python3.12-langgraph-checkpoint-postgres-2.0.21-dist...
patching script interpreter paths in /nix/store/zfhm3wm716sa5pwxw867jnlgnnk461dq-python3.12-langgraph-checkpoint-postgres-2.0.21-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: langgraph.checkpoint.postgres
Running phase: pytestCheckPhase
@nix {"action":"setPhase","phase":"pytestCheckPhase"}
Executing pytestCheckPhase
/nix/store/acnrn6sjipn0g53hkp93l83rzxd49bj2-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python313Packages.langgraph-checkpoint-postgres
<pre>checking for references to /build/ in /nix/store/5xlmjdrnq3lj636x5nkxx9mshdcq3jgn-python3.13-langgraph-checkpoint-postgres-2.0.21-dist...
patching script interpreter paths in /nix/store/5xlmjdrnq3lj636x5nkxx9mshdcq3jgn-python3.13-langgraph-checkpoint-postgres-2.0.21-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: langgraph.checkpoint.postgres
Running phase: pytestCheckPhase
@nix {"action":"setPhase","phase":"pytestCheckPhase"}
Executing pytestCheckPhase
/nix/store/acnrn6sjipn0g53hkp93l83rzxd49bj2-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>
