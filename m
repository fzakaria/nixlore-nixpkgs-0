From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcstatus: 14.1.0 -> 14.2.0
Date: Wed, 30 Sep 2026 13:53:29 +0000
Message-ID: <568605.c5912700801@nixpkgs.nixlore.dev>
In-Reply-To: <568605@nixpkgs.nixlore.dev>
References: <568605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568605#issuecomment-5912700801
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568605`
Commit: `b597e4704723c806f6a137ad45b895913fae3ada`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.minecraft_server

  ✅ 3 packages built:

- mcstatus
- python314Packages.mcstatus
- python313Packages.mcstatus

---

tests.home-assistant-components.minecraft_server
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
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/minecraft_server --ignore-glob=tests/components/minecraft_server/test_binary_sensor.py --ignore-glob=tests/components/minecraft_server/test_diagnostics.py --ignore-glob=tests/components/minecraft_server/test_init.py --ignore-glob=tests/components/minecraft_server/test_sensor.py --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/minecraft_server/conftest.py&#x27;.
tests/components/minecraft_server/conftest.py:9: in &lt;module&gt;
    from .const import TEST_ADDRESS, TEST_CONFIG_ENTRY_ID
tests/components/minecraft_server/const.py:24: in &lt;module&gt;
    TEST_JAVA_STATUS_RESPONSE = JavaStatusResponse(
E   TypeError: JavaStatusResponse.__init__() missing 1 required positional argument: &#x27;is_modded&#x27;</pre>
