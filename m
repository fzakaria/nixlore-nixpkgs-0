From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickgen: migrate to pyproject
Date: Wed, 20 May 2026 17:38:16 +0000
Message-ID: <520684.c4500968909@nixpkgs.nixlore.dev>
In-Reply-To: <520684@nixpkgs.nixlore.dev>
References: <520684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520684#issuecomment-4500968909
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#520684](https://github.com/NixOS/nixpkgs/pull/520684)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520684`
Commit: [`36c160caa385d55f4ac92265ab35e00c56471e4b`](https://github.com/NixOS/nixpkgs/commit/36c160caa385d55f4ac92265ab35e00c56471e4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36c160caa385d55f4ac92265ab35e00c56471e4b..pull/520684/head))
Merge: [`2a31ee605d2dffc75393eabb27820f5052280889`](https://github.com/NixOS/nixpkgs/commit/2a31ee605d2dffc75393eabb27820f5052280889)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/26178180758

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- banana-cursor
- bibata-cursors
- clickgen (python313Packages.clickgen)
- clickgen.dist (python313Packages.clickgen.dist)
- fuchsia-cursor
- maplestory-cursor
- pokemon-cursor
- python314Packages.clickgen
- python314Packages.clickgen.dist

---

Error logs: `x86_64-linux`

clickgen
<pre>adding &#x27;clickgen/writer/x11.pyi&#x27;
adding &#x27;clickgen-2.2.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;clickgen-2.2.5.dist-info/METADATA&#x27;
adding &#x27;clickgen-2.2.5.dist-info/WHEEL&#x27;
adding &#x27;clickgen-2.2.5.dist-info/entry_points.txt&#x27;
adding &#x27;clickgen-2.2.5.dist-info/top_level.txt&#x27;
adding &#x27;clickgen-2.2.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built clickgen-2.2.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for clickgen-2.2.5-py3-none-any.whl
  - pillow not installed
  - pyyaml not installed
  - attrs not installed
  - numpy not installed
  - toml not installed</pre>

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- banana-cursor
- bibata-cursors
- clickgen (python313Packages.clickgen)
- clickgen.dist (python313Packages.clickgen.dist)
- fuchsia-cursor
- maplestory-cursor
- pokemon-cursor
- python314Packages.clickgen
- python314Packages.clickgen.dist

---

Error logs: `aarch64-linux`

clickgen
<pre>adding &#x27;clickgen/writer/x11.pyi&#x27;
adding &#x27;clickgen-2.2.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;clickgen-2.2.5.dist-info/METADATA&#x27;
adding &#x27;clickgen-2.2.5.dist-info/WHEEL&#x27;
adding &#x27;clickgen-2.2.5.dist-info/entry_points.txt&#x27;
adding &#x27;clickgen-2.2.5.dist-info/top_level.txt&#x27;
adding &#x27;clickgen-2.2.5.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built clickgen-2.2.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for clickgen-2.2.5-py3-none-any.whl
  - pillow not installed
  - pyyaml not installed
  - attrs not installed
  - numpy not installed
  - toml not installed</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
