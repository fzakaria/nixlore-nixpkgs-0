From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyocd: fix
Date: Tue, 26 Aug 2025 21:09:21 +0000
Message-ID: <437263.c3225737024@nixpkgs.nixlore.dev>
In-Reply-To: <437263@nixpkgs.nixlore.dev>
References: <437263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437263#issuecomment-3225737024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437263`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17250279399

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.spsdk
- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python312Packages.spsdk.dist
- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist
- python313Packages.spsdk.dist

  :white_check_mark: 8 packages built:

- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist

---

Error logs: `x86_64-linux`

python312Packages.spsdk-pyocd
<pre>creating '/build/spsdk_pyocd-0.3.2/dist/.tmp-4eejvsjj/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

python313Packages.spsdk-pyocd
<pre>creating '/build/spsdk_pyocd-0.3.2/dist/.tmp-3lq6d_8v/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist

  :white_check_mark: 8 packages built:

- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist

---

Error logs: `aarch64-linux`

python312Packages.spsdk-pyocd
<pre>creating '/build/spsdk_pyocd-0.3.2/dist/.tmp-2azzdjh2/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

python313Packages.spsdk-pyocd
<pre>creating '/build/spsdk_pyocd-0.3.2/dist/.tmp-png8l75g/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist

  :white_check_mark: 8 packages built:

- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist

---

Error logs: `x86_64-darwin`

python312Packages.spsdk-pyocd
<pre>creating '/nix/build/nix-build-python3.12-spsdk-pyocd-0.3.2.drv-3714-1531917795/spsdk_pyocd-0.3.2/dist/.tmp-5ojv12oc/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-x86_64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

python313Packages.spsdk-pyocd
<pre>creating '/nix/build/nix-build-python3.13-spsdk-pyocd-0.3.2.drv-3714-1531917793/spsdk_pyocd-0.3.2/dist/.tmp-korlpsa5/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-x86_64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.spsdk
- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python312Packages.spsdk.dist
- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist
- python313Packages.spsdk.dist

  :white_check_mark: 8 packages built:

- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist

---

Error logs: `aarch64-darwin`

python312Packages.spsdk-pyocd
<pre>creating '/nix/build/nix-build-python3.12-spsdk-pyocd-0.3.2.drv-2297-387365432/spsdk_pyocd-0.3.2/dist/.tmp-i1c3mlpk/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-arm64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>

python313Packages.spsdk-pyocd
<pre>creating '/nix/build/nix-build-python3.13-spsdk-pyocd-0.3.2.drv-2297-387365434/spsdk_pyocd-0.3.2/dist/.tmp-ubt1ps1y/spsdk_pyocd-0.3.2-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-arm64/wheel' to it
adding 'spsdk_pyocd/__init__.py'
adding 'spsdk_pyocd/probe.py'
adding 'spsdk_pyocd/__pyinstaller/__init__.py'
adding 'spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py'
adding 'spsdk_pyocd-0.3.2.dist-info/licenses/LICENSE'
adding 'spsdk_pyocd-0.3.2.dist-info/METADATA'
adding 'spsdk_pyocd-0.3.2.dist-info/WHEEL'
adding 'spsdk_pyocd-0.3.2.dist-info/entry_points.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/top_level.txt'
adding 'spsdk_pyocd-0.3.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built spsdk_pyocd-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.2-py3-none-any.whl
  - pyocd<0.37,>=0.35.1 not satisfied by version 0.38.0</pre>
