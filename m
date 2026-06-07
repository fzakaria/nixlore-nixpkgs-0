From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-duco-connectivity: init at 0.5.0
Date: Sun, 07 Jun 2026 03:51:06 +0000
Message-ID: <529012.c4641344688@nixpkgs.nixlore.dev>
In-Reply-To: <529012@nixpkgs.nixlore.dev>
References: <529012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529012#issuecomment-4641344688
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529012`
Commit: [`359f0b90ad9bf4d1dbd2dd7293fb207563a4108d`](https://github.com/NixOS/nixpkgs/commit/359f0b90ad9bf4d1dbd2dd7293fb207563a4108d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/359f0b90ad9bf4d1dbd2dd7293fb207563a4108d..pull/529012/head))
Merge: [`e86d7c456e76f6e70197a953f992d489a6bc5d73`](https://github.com/NixOS/nixpkgs/commit/e86d7c456e76f6e70197a953f992d489a6bc5d73)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/27081853832

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.duco

  :white_check_mark: 2 packages built:

- python313Packages.python-duco-connectivity
- python314Packages.python-duco-connectivity

---

tests.home-assistant-components.duco
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/duco --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/duco/conftest.py&#x27;.
tests/components/duco/conftest.py:7: in &lt;module&gt;
    from duco_connectivity import (
E   ImportError: cannot import name &#x27;DiagStatus&#x27; from &#x27;duco_connectivity&#x27; (/nix/store/pjp5klbpxq8nhiflf37ygaxx17pjw7cq-python3.14-python-duco-connectivity-0.6.0/lib/python3.14/site-packages/duco_connectivity/__init__.py)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.duco

  :white_check_mark: 2 packages built:

- python313Packages.python-duco-connectivity
- python314Packages.python-duco-connectivity

---

tests.home-assistant-components.duco
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/duco --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/duco/conftest.py&#x27;.
tests/components/duco/conftest.py:7: in &lt;module&gt;
    from duco_connectivity import (
E   ImportError: cannot import name &#x27;DiagStatus&#x27; from &#x27;duco_connectivity&#x27; (/nix/store/k8yrqpmi4mr6kmi5ymicdiz56j0frv1x-python3.14-python-duco-connectivity-0.6.0/lib/python3.14/site-packages/duco_connectivity/__init__.py)</pre>
