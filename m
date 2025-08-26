From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.docling-jobkit: fix build
Date: Tue, 26 Aug 2025 03:00:17 +0000
Message-ID: <436526.c3222411019@nixpkgs.nixlore.dev>
In-Reply-To: <436526@nixpkgs.nixlore.dev>
References: <436526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436526#issuecomment-3222411019
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436526`
Commit: `c7b3ca7bf0009df6253f35a2631e2777c1f61358`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-serve
- python312Packages.docling-serve.dist

  :white_check_mark: 4 packages built:

- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-serve
- python312Packages.docling-serve.dist

  :white_check_mark: 4 packages built:

- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-serve
- python312Packages.docling-serve.dist

  :white_check_mark: 4 packages built:

- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

---

Error logs: `x86_64-linux`

docling-serve
<pre>adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

python312Packages.docling-serve
<pre>adding 'docling_serve/datamodel/requests.py'
adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

---

Error logs: `x86_64-darwin`

docling-serve
<pre>adding 'docling_serve/datamodel/requests.py'
adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-docling-serve-1.1.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-docling-serve-1.1.0.drv-0/b/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-docling-serve-1.1.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

python312Packages.docling-serve
<pre>adding 'docling_serve/datamodel/requests.py'
adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.12-docling-serve-1.1.0.drv-0/source/dist /private/tmp/nix-build-python3.12-docling-serve-1.1.0.drv-0/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/private/tmp/nix-build-python3.12-docling-serve-1.1.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

---

Error logs: `aarch64-darwin`

docling-serve
<pre>adding 'docling_serve/datamodel/requests.py'
adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-docling-serve-1.1.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-docling-serve-1.1.0.drv-0/b/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-docling-serve-1.1.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

python312Packages.docling-serve
<pre>adding 'docling_serve/datamodel/requests.py'
adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-serve-1.1.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-serve-1.1.0.drv-0/b/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-serve-1.1.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>
