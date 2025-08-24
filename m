From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.docling: 2.43.0 -> 2.47.1; fix build
Date: Sun, 24 Aug 2025 18:40:42 +0000
Message-ID: <436319.c3218295479@nixpkgs.nixlore.dev>
In-Reply-To: <436319@nixpkgs.nixlore.dev>
References: <436319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436319#issuecomment-3218295479
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436319`
Commit: `6e17d1560a09a8a13d9a4c21212cf82b7773dadd`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 20 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 20 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 20 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---

Error logs: `x86_64-linux`

python312Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

---

Error logs: `x86_64-darwin`

python312Packages.docling-jobkit
<pre>Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

python313Packages.docling-jobkit
<pre>Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

---

Error logs: `aarch64-darwin`

python312Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

python313Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>
