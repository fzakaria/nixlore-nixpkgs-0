From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.weheat: 2025.6.10 -> 2025.11.24
Date: Fri, 19 Dec 2025 08:51:43 +0000
Message-ID: <471974.c3674152502@nixpkgs.nixlore.dev>
In-Reply-To: <471974@nixpkgs.nixlore.dev>
References: <471974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471974#issuecomment-3674152502
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471974`
Commit: `e5c1bc492edb50248d2736ea998cf496cc7bea0f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.weheat

  :white_check_mark: 4 packages built:

- python312Packages.weheat
- python312Packages.weheat.dist
- python313Packages.weheat
- python313Packages.weheat.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.weheat
<pre>no Makefile or custom installCheckPhase, doing nothing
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
pytest flags: -m pytest tests/components/weheat --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/weheat/conftest.py&#x27;.
tests/components/weheat/conftest.py:16: in &lt;module&gt;
    from homeassistant.components.weheat.const import DOMAIN
homeassistant/components/weheat/__init__.py:23: in &lt;module&gt;
    from .coordinator import (
homeassistant/components/weheat/coordinator.py:8: in &lt;module&gt;
    from weheat.exceptions import (
E   ImportError: cannot import name &#x27;TooManyRequestsException&#x27; from &#x27;weheat.exceptions&#x27; (/nix/store/ppdpasaxhpai878hgrdv5j429c7infy4-python3.13-weheat-2025.11.24/lib/python3.13/site-packages/weheat/exceptions.py)</pre>
