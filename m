From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual: 6.2.1 -> 6.3.0
Date: Sat, 11 Oct 2025 12:50:21 +0000
Message-ID: <450985.c3393290506@nixpkgs.nixlore.dev>
In-Reply-To: <450985@nixpkgs.nixlore.dev>
References: <450985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450985#issuecomment-3393290506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450985`
Commit: [`efcc6b93723e8c70e000c23fc7428755ad97fe0e`](https://github.com/NixOS/nixpkgs/commit/efcc6b93723e8c70e000c23fc7428755ad97fe0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efcc6b93723e8c70e000c23fc7428755ad97fe0e..pull/450985/head))
Merge: [`b7e5d0b018193c82058c61726ddd216019409d36`](https://github.com/NixOS/nixpkgs/commit/b7e5d0b018193c82058c61726ddd216019409d36)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/18429491904

---
### `x86_64-linux`

  :x: 91 packages failed to build:

- bagels
- bagels.dist
- browsr
- browsr.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- isd
- isd.dist
- isponsorblocktv
- isponsorblocktv.dist
- jiratui
- jiratui.dist
- memray
- memray.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-autocomplete
- python313Packages.textual-autocomplete.dist
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `x86_64-linux`

python312Packages.textual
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
Successfully built textual-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textual-6.3.0-py3-none-any.whl
  - rich&gt;=14.2.0 not satisfied by version 14.1.0</pre>

---
### `aarch64-linux`

  :x: 91 packages failed to build:

- bagels
- bagels.dist
- browsr
- browsr.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- isd
- isd.dist
- isponsorblocktv
- isponsorblocktv.dist
- jiratui
- jiratui.dist
- memray
- memray.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-autocomplete
- python313Packages.textual-autocomplete.dist
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `aarch64-linux`

python312Packages.textual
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
Successfully built textual-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textual-6.3.0-py3-none-any.whl
  - rich&gt;=14.2.0 not satisfied by version 14.1.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 86 packages failed to build:

- bagels
- bagels.dist
- browsr
- browsr.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- isponsorblocktv
- isponsorblocktv.dist
- jiratui
- jiratui.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-autocomplete
- python313Packages.textual-autocomplete.dist
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `x86_64-darwin`

python312Packages.textual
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
Successfully built textual-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textual-6.3.0-py3-none-any.whl
  - rich&gt;=14.2.0 not satisfied by version 14.1.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 86 packages failed to build:

- bagels
- bagels.dist
- browsr
- browsr.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- isponsorblocktv
- isponsorblocktv.dist
- jiratui
- jiratui.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-autocomplete
- python313Packages.textual-autocomplete.dist
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `aarch64-darwin`

python312Packages.textual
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
Successfully built textual-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textual-6.3.0-py3-none-any.whl
  - rich&gt;=14.2.0 not satisfied by version 14.1.0</pre>
