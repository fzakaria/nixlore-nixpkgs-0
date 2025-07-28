From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smolagents: temporary fix for transformers compat
Date: Mon, 28 Jul 2025 16:11:46 +0000
Message-ID: <429115.c3127969597@nixpkgs.nixlore.dev>
In-Reply-To: <429115@nixpkgs.nixlore.dev>
References: <429115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429115#issuecomment-3127969597
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429115`
Commit: `2e1ecac47bd1888f17c0149c99372c941839e0f4`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---

Error logs: `x86_64-linux`

python312Packages.txtai
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/djnna5xbdag9mjc8k7vc2jwjw6mrcv7i-python3.12-txtai-8.6.0-dist
checking for references to /build/ in /nix/store/djnna5xbdag9mjc8k7vc2jwjw6mrcv7i-python3.12-txtai-8.6.0-dist...
patching script interpreter paths in /nix/store/djnna5xbdag9mjc8k7vc2jwjw6mrcv7i-python3.12-txtai-8.6.0-dist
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
Check whether the following modules can be imported: txtai
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
Disabled tests path glob "test/python/testapi/testapipipelines.py" does not match any paths. Aborting</pre>

python313Packages.txtai
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/8zicwylg4fga12xdnixqdxy25jcppkyf-python3.13-txtai-8.6.0-dist
checking for references to /build/ in /nix/store/8zicwylg4fga12xdnixqdxy25jcppkyf-python3.13-txtai-8.6.0-dist...
patching script interpreter paths in /nix/store/8zicwylg4fga12xdnixqdxy25jcppkyf-python3.13-txtai-8.6.0-dist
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
Check whether the following modules can be imported: txtai
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
Disabled tests path glob "test/python/testapi/testapipipelines.py" does not match any paths. Aborting</pre>

---

Error logs: `aarch64-linux`

python312Packages.txtai
<pre>patching script interpreter paths in /nix/store/6sz3n9bcfy3r9nkkhgyr2jsb1ivn5df5-python3.12-txtai-8.6.0
stripping (with command strip and flags -S -p) in  /nix/store/6sz3n9bcfy3r9nkkhgyr2jsb1ivn5df5-python3.12-txtai-8.6.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/vmjbzspzsmqc9cc1a390pmwyqnw77rjn-python3.12-txtai-8.6.0-dist
checking for references to /build/ in /nix/store/vmjbzspzsmqc9cc1a390pmwyqnw77rjn-python3.12-txtai-8.6.0-dist...
patching script interpreter paths in /nix/store/vmjbzspzsmqc9cc1a390pmwyqnw77rjn-python3.12-txtai-8.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: txtai
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
Running phase: pytestCheckPhase
Executing pytestCheckPhase
Disabled tests path glob "test/python/testapi/testapipipelines.py" does not match any paths. Aborting</pre>

python313Packages.txtai
<pre>patching script interpreter paths in /nix/store/1dlqjiwy8p6n07k344xclf2j5kwpnxyv-python3.13-txtai-8.6.0
stripping (with command strip and flags -S -p) in  /nix/store/1dlqjiwy8p6n07k344xclf2j5kwpnxyv-python3.13-txtai-8.6.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/na71wkdzb8yn6hh9j2m5z5za8fa6qp84-python3.13-txtai-8.6.0-dist
checking for references to /build/ in /nix/store/na71wkdzb8yn6hh9j2m5z5za8fa6qp84-python3.13-txtai-8.6.0-dist...
patching script interpreter paths in /nix/store/na71wkdzb8yn6hh9j2m5z5za8fa6qp84-python3.13-txtai-8.6.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: txtai
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
Running phase: pytestCheckPhase
Executing pytestCheckPhase
Disabled tests path glob "test/python/testapi/testapipipelines.py" does not match any paths. Aborting</pre>
