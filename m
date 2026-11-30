From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iaqualink: 0.7.0 -> 0.8.0
Date: Mon, 30 Nov 2026 19:10:26 +0000
Message-ID: <595690.c7288957758@nixpkgs.nixlore.dev>
In-Reply-To: <595690@nixpkgs.nixlore.dev>
References: <595690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595690#issuecomment-7288957758
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595690`
Commit: `174af0829e1926f63c75b86c1f0a16d1547c5379`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.iaqualink

  ✅ 2 packages built:

- python313Packages.iaqualink
- python314Packages.iaqualink

---

tests.home-assistant-components.iaqualink
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/iaqualink --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/iaqualink/conftest.py&#x27;.
tests/components/iaqualink/conftest.py:9: in &lt;module&gt;
    from iaqualink.systems.iaqua.device import (
E   ImportError: cannot import name &#x27;IaquaThermostat&#x27; from &#x27;iaqualink.systems.iaqua.device&#x27; (/nix/store/gpbcfsm174pwg960hm7jlz2928vlmhkv-python3.14-iaqualink-0.8.0/lib/python3.14/site-packages/iaqualink/systems/iaqua/device.py)</pre>
