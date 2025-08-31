From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.urwidgets: fix build
Date: Sun, 31 Aug 2025 12:29:35 +0000
Message-ID: <438872.c3240111396@nixpkgs.nixlore.dev>
In-Reply-To: <438872@nixpkgs.nixlore.dev>
References: <438872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438872#issuecomment-3240111396
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toot is fixed in #437221

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438872`
Commit: [`75eb5bee1aa8a75001e3fdab671f8bc32aa024bf`](https://github.com/NixOS/nixpkgs/commit/75eb5bee1aa8a75001e3fdab671f8bc32aa024bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75eb5bee1aa8a75001e3fdab671f8bc32aa024bf..pull/438872/head))
Merge: [`0503835bef50067e7b3f15456ef7cb44a7b49ba8`](https://github.com/NixOS/nixpkgs/commit/0503835bef50067e7b3f15456ef7cb44a7b49ba8)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/17356947369

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- toot
- toot.dist

  :white_check_mark: 4 packages built:

- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist

---

Error logs: `x86_64-linux`

toot
<pre>adding &#x27;toot/tui/richtext/__init__.py&#x27;
adding &#x27;toot/tui/richtext/richtext.py&#x27;
adding &#x27;toot/utils/__init__.py&#x27;
adding &#x27;toot/utils/datetime.py&#x27;
adding &#x27;toot/utils/language.py&#x27;
adding &#x27;toot-0.47.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;toot-0.47.1.dist-info/METADATA&#x27;
adding &#x27;toot-0.47.1.dist-info/WHEEL&#x27;
adding &#x27;toot-0.47.1.dist-info/entry_points.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/top_level.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built toot-0.47.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for toot-0.47.1-py3-none-any.whl
  - urwid&lt;3.0,&gt;=2.0.0 not satisfied by version 3.0.2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- toot
- toot.dist

  :white_check_mark: 4 packages built:

- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist

---

Error logs: `aarch64-linux`

toot
<pre>adding &#x27;toot/tui/richtext/__init__.py&#x27;
adding &#x27;toot/tui/richtext/richtext.py&#x27;
adding &#x27;toot/utils/__init__.py&#x27;
adding &#x27;toot/utils/datetime.py&#x27;
adding &#x27;toot/utils/language.py&#x27;
adding &#x27;toot-0.47.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;toot-0.47.1.dist-info/METADATA&#x27;
adding &#x27;toot-0.47.1.dist-info/WHEEL&#x27;
adding &#x27;toot-0.47.1.dist-info/entry_points.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/top_level.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built toot-0.47.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for toot-0.47.1-py3-none-any.whl
  - urwid&lt;3.0,&gt;=2.0.0 not satisfied by version 3.0.2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- toot
- toot.dist

  :white_check_mark: 4 packages built:

- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist

---

Error logs: `x86_64-darwin`

toot
<pre>adding &#x27;toot/tui/richtext/__init__.py&#x27;
adding &#x27;toot/tui/richtext/richtext.py&#x27;
adding &#x27;toot/utils/__init__.py&#x27;
adding &#x27;toot/utils/datetime.py&#x27;
adding &#x27;toot/utils/language.py&#x27;
adding &#x27;toot-0.47.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;toot-0.47.1.dist-info/METADATA&#x27;
adding &#x27;toot-0.47.1.dist-info/WHEEL&#x27;
adding &#x27;toot-0.47.1.dist-info/entry_points.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/top_level.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built toot-0.47.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for toot-0.47.1-py3-none-any.whl
  - urwid&lt;3.0,&gt;=2.0.0 not satisfied by version 3.0.2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- toot
- toot.dist

  :white_check_mark: 4 packages built:

- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist

---

Error logs: `aarch64-darwin`

toot
<pre>adding &#x27;toot/tui/richtext/__init__.py&#x27;
adding &#x27;toot/tui/richtext/richtext.py&#x27;
adding &#x27;toot/utils/__init__.py&#x27;
adding &#x27;toot/utils/datetime.py&#x27;
adding &#x27;toot/utils/language.py&#x27;
adding &#x27;toot-0.47.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;toot-0.47.1.dist-info/METADATA&#x27;
adding &#x27;toot-0.47.1.dist-info/WHEEL&#x27;
adding &#x27;toot-0.47.1.dist-info/entry_points.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/top_level.txt&#x27;
adding &#x27;toot-0.47.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built toot-0.47.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for toot-0.47.1-py3-none-any.whl
  - urwid&lt;3.0,&gt;=2.0.0 not satisfied by version 3.0.2</pre>
