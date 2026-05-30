From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytenable: 1.9.1 -> 26.5.1
Date: Sat, 30 May 2026 08:13:32 +0000
Message-ID: <525478.c4582229576@nixpkgs.nixlore.dev>
In-Reply-To: <525478@nixpkgs.nixlore.dev>
References: <525478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525478#issuecomment-4582229576
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525478`
Commit: `4b207b2ad9d4d7c7ea8cddd47be520a42cefce7c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- audiness
- faraday-agent-dispatcher

  :white_check_mark: 2 packages built:

- python313Packages.pytenable
- python314Packages.pytenable

---

audiness
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built audiness-1.0.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/audiness-1.0.1...OK
Repacking wheel as ./audiness-1.0.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for audiness-1.0.1-py3-none-any.whl
  - pytenable&lt;2.0,&gt;=1.9 not satisfied by version 26.5.1</pre>

faraday-agent-dispatcher
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;marshmallow&#x27;:
  marshmallow 3.26.2 (/nix/store/x3fklyl6mvp5q03jgk9jsvhyx9gljjzm-python3.13-marshmallow-3.26.2)
    dependency chain:
      this derivation: /nix/store/kvbrxpr0zqc0g18vdy25fwkfkcv7igv1-faraday-agent-dispatcher-3.9.1
      ...depending on: /nix/store/ylxh5m0qcrsdprrhv22rambl13kpffpg-python3.13-faraday-agent-parameters-types-1.9.1
      ...depending on: /nix/store/x3fklyl6mvp5q03jgk9jsvhyx9gljjzm-python3.13-marshmallow-3.26.2
  marshmallow 4.2.0 (/nix/store/palmk849aa6cmrndazsqfrda6bhga5ij-python3.13-marshmallow-4.2.0)
    dependency chain:
      this derivation: /nix/store/kvbrxpr0zqc0g18vdy25fwkfkcv7igv1-faraday-agent-dispatcher-3.9.1
      ...depending on: /nix/store/c6p9d4yap9w7klbrss86m6y3xpx96pmm-python3.13-pytenable-26.5.1
      ...depending on: /nix/store/palmk849aa6cmrndazsqfrda6bhga5ij-python3.13-marshmallow-4.2.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>
