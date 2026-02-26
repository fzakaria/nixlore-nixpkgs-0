From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prana-api-client: init at 0.12.0
Date: Thu, 26 Feb 2026 17:37:03 +0000
Message-ID: <494434.c3968139667@nixpkgs.nixlore.dev>
In-Reply-To: <494434@nixpkgs.nixlore.dev>
References: <494434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494434#issuecomment-3968139667
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494434`
Commit: [`8f593aa6425deb2e7e5729ebbf181594758f2210`](https://github.com/NixOS/nixpkgs/commit/8f593aa6425deb2e7e5729ebbf181594758f2210) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f593aa6425deb2e7e5729ebbf181594758f2210..pull/494434/head))
Merge: [`b95f956c6610811cb363ade9a31e7411905e2b66`](https://github.com/NixOS/nixpkgs/commit/b95f956c6610811cb363ade9a31e7411905e2b66)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22453571108

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.prana

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.prana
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
pytest flags: -m pytest tests/components/prana --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/prana/conftest.py&#x27;.
tests/components/prana/conftest.py:9: in &lt;module&gt;
    from homeassistant.components.prana.const import DOMAIN
homeassistant/components/prana/__init__.py:13: in &lt;module&gt;
    from .coordinator import PranaConfigEntry, PranaCoordinator
homeassistant/components/prana/coordinator.py:15: in &lt;module&gt;
    from prana_local_api_client.prana_api_client import PranaLocalApiClient
E   ModuleNotFoundError: No module named &#x27;prana_local_api_client.prana_api_client&#x27;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.prana

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.prana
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
pytest flags: -m pytest tests/components/prana --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/prana/conftest.py&#x27;.
tests/components/prana/conftest.py:9: in &lt;module&gt;
    from homeassistant.components.prana.const import DOMAIN
homeassistant/components/prana/__init__.py:13: in &lt;module&gt;
    from .coordinator import PranaConfigEntry, PranaCoordinator
homeassistant/components/prana/coordinator.py:15: in &lt;module&gt;
    from prana_local_api_client.prana_api_client import PranaLocalApiClient
E   ModuleNotFoundError: No module named &#x27;prana_local_api_client.prana_api_client&#x27;</pre>
