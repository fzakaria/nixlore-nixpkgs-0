From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygraphviz: 2.0 -> 2.0.1
Date: Sun, 16 Aug 2026 16:43:06 +0000
Message-ID: <543878.c5308510463@nixpkgs.nixlore.dev>
In-Reply-To: <543878@nixpkgs.nixlore.dev>
References: <543878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543878#issuecomment-5308510463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543878`
Commit: `ac81fe1b1b18b4c4080e6f51e8a7b9172e3a7564`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.amqtt
- python313Packages.volvooncall
- python314Packages.amqtt
- python314Packages.volvooncall

  :x: 6 packages failed to build:

- leanblueprint
- python313Packages.leanblueprint
- python313Packages.plastexdepgraph
- python313Packages.ydata-profiling
- python314Packages.leanblueprint
- python314Packages.plastexdepgraph

  :white_check_mark: 38 packages built:

- androguard
- apkleaks
- diffoscope
- dnsviz
- fdroidserver
- jadx
- napalm
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- nix-visualize
- peering-manager
- python313Packages.androguard
- python313Packages.consonance
- python313Packages.dissononce
- python313Packages.junos-eznc
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.pygraphviz
- python313Packages.pysnooz
- python313Packages.transitions
- python313Packages.visions
- python313Packages.yowsup
- python314Packages.androguard
- python314Packages.consonance
- python314Packages.dissononce
- python314Packages.junos-eznc
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.pygraphviz
- python314Packages.pysnooz
- python314Packages.transitions
- python314Packages.visions
- python314Packages.yowsup
- quark-engine
- sbomnix
- tests.home-assistant-components.snooz

---

Error logs: `x86_64-linux`

python313Packages.plastexdepgraph
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/2gdmpmangwchknrf7pa9ay3bkmhc05l8-python3.13-plastexdepgraph-0.0.5
checking for references to /build/ in /nix/store/2gdmpmangwchknrf7pa9ay3bkmhc05l8-python3.13-plastexdepgraph-0.0.5...
patching script interpreter paths in /nix/store/2gdmpmangwchknrf7pa9ay3bkmhc05l8-python3.13-plastexdepgraph-0.0.5
stripping (with command strip and flags -S -p) in /nix/store/2gdmpmangwchknrf7pa9ay3bkmhc05l8-python3.13-plastexdepgraph-0.0.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/s8x35vj2axgpv89bqyq9f4wd7mf07i6l-python3.13-plastexdepgraph-0.0.5-dist
checking for references to /build/ in /nix/store/s8x35vj2axgpv89bqyq9f4wd7mf07i6l-python3.13-plastexdepgraph-0.0.5-dist...
patching script interpreter paths in /nix/store/s8x35vj2axgpv89bqyq9f4wd7mf07i6l-python3.13-plastexdepgraph-0.0.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;plastexdepgraph&#x27; derivation has version &#x27;0.0.5&#x27; but .dist-info/METADATA specifies version &#x27;0.0.4&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.ydata-profiling
<pre>adding &#x27;ydata_profiling/visualisation/utils.py&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/METADATA&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/WHEEL&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/entry_points.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/top_level.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ydata_profiling-4.18.1-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ydata_profiling-4.18.1...OK
Repacking wheel as ./ydata_profiling-4.18.1-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ydata_profiling-4.18.1-py2.py3-none-any.whl
  - pandas!=1.4.0,&lt;3.0,&gt;1.5 not satisfied by version 3.0.4
  - visions&lt;0.8.2,&gt;=0.7.5 not satisfied by version 0.8.2</pre>

python314Packages.plastexdepgraph
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/sb75y9q1a428n6ynx3b5kxx30y3yabd9-python3.14-plastexdepgraph-0.0.5
checking for references to /build/ in /nix/store/sb75y9q1a428n6ynx3b5kxx30y3yabd9-python3.14-plastexdepgraph-0.0.5...
patching script interpreter paths in /nix/store/sb75y9q1a428n6ynx3b5kxx30y3yabd9-python3.14-plastexdepgraph-0.0.5
stripping (with command strip and flags -S -p) in /nix/store/sb75y9q1a428n6ynx3b5kxx30y3yabd9-python3.14-plastexdepgraph-0.0.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/lc2y1nhfdh85ghh2apy7mdp8rbq55v58-python3.14-plastexdepgraph-0.0.5-dist
checking for references to /build/ in /nix/store/lc2y1nhfdh85ghh2apy7mdp8rbq55v58-python3.14-plastexdepgraph-0.0.5-dist...
patching script interpreter paths in /nix/store/lc2y1nhfdh85ghh2apy7mdp8rbq55v58-python3.14-plastexdepgraph-0.0.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase</pre>
