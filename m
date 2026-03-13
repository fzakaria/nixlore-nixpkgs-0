From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual: 8.0.2 -> 8.1.1
Date: Fri, 13 Mar 2026 00:15:49 +0000
Message-ID: <499400.c4051265332@nixpkgs.nixlore.dev>
In-Reply-To: <499400@nixpkgs.nixlore.dev>
References: <499400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499400#issuecomment-4051265332
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shrinkray` is fixed, no new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499400`
Commit: `d350212ff061f08049de56277e9d0b9461e924b8`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python314Packages.tt-flash
- python314Packages.tt-flash.dist
- tt-smi
- tt-smi.dist
- tt-system-tools

  :white_check_mark: 106 packages built:

- bagels
- bagels.dist
- browsr
- browsr.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frigate
- frogmouth
- frogmouth.dist
- grummage
- grummage.dist
- isd
- isd.dist
- isponsorblocktv
- isponsorblocktv.dist
- memray (python313Packages.memray)
- memray.dist (python313Packages.memray.dist)
- mistral-vibe
- mistral-vibe.dist
- mutmut
- mutmut.dist
- nb-cli
- nb-cli.dist
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- posting
- posting.dist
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
- python313Packages.textual-plotext
- python313Packages.textual-plotext.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- python314Packages.manifestoo
- python314Packages.manifestoo.dist
- python314Packages.memray
- python314Packages.memray.dist
- python314Packages.pytest-textual-snapshot
- python314Packages.pytest-textual-snapshot.dist
- python314Packages.textual
- python314Packages.textual-autocomplete
- python314Packages.textual-autocomplete.dist
- python314Packages.textual-dev
- python314Packages.textual-dev.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-plotext
- python314Packages.textual-plotext.dist
- python314Packages.textual-serve
- python314Packages.textual-serve.dist
- python314Packages.textual-slider
- python314Packages.textual-slider.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.textual-universal-directorytree
- python314Packages.textual-universal-directorytree.dist
- python314Packages.textual.dist
- python314Packages.tt-tools-common
- python314Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- shrinkray
- shrinkray.dist
- smassh
- smassh.dist
- sqlit-tui
- sqlit-tui.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- tt-burnin
- tt-burnin.dist
- tt-topology
- tt-topology.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `x86_64-linux`

harlequin
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built harlequin-2.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/harlequin-2.5.1...OK
Repacking wheel as ./harlequin-2.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for harlequin-2.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.5 not satisfied by version 0.14.0</pre>

jiratui
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/r9vkwsy3398sm57x1xgzv3svfhjrh6dn-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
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

ERROR Missing dependencies:
	uv_build&lt;0.10.0,&gt;=0.9.2</pre>

python313Packages.tt-flash
<pre>adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - pyluwen~=0.8.0 not satisfied by version 0.7.11</pre>

tt-smi
<pre>adding &#x27;tt_smi/log.py&#x27;
adding &#x27;tt_smi/tt_smi.py&#x27;
adding &#x27;tt_smi/tt_smi_backend.py&#x27;
adding &#x27;tt_smi/tt_smi_style.css&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/METADATA&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/WHEEL&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/entry_points.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/top_level.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built tt_smi-3.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_smi-3.0.30-py3-none-any.whl
  - tt-tools-common==1.4.28 not satisfied by version 1.6.0</pre>
