From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyvlx: 0.2.28 -> 0.2.30
Date: Sun, 22 Feb 2026 15:52:11 +0000
Message-ID: <493072.c3941254176@nixpkgs.nixlore.dev>
In-Reply-To: <493072@nixpkgs.nixlore.dev>
References: <493072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493072#issuecomment-3941254176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493072`
Commit: `96b2d39f1f92a0e0a0100e9732e978efb3df34fb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.velux

  :white_check_mark: 4 packages built:

- python313Packages.pyvlx
- python313Packages.pyvlx.dist
- python314Packages.pyvlx
- python314Packages.pyvlx.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.velux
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
pytest flags: -m pytest tests/components/velux --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/velux/conftest.py&#x27;.
tests/components/velux/conftest.py:7: in &lt;module&gt;
    from pyvlx.lightening_device import LighteningDevice
E   ModuleNotFoundError: No module named &#x27;pyvlx.lightening_device&#x27;</pre>
