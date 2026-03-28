From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.switchbot-api: 2.10.0 -> 2.11.0
Date: Sat, 28 Mar 2026 20:19:34 +0000
Message-ID: <504414.c4148745894@nixpkgs.nixlore.dev>
In-Reply-To: <504414@nixpkgs.nixlore.dev>
References: <504414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504414#issuecomment-4148745894
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504414`
Commit: [`274f852cb6c43b30c5a29d607eaf925b570bdb75`](https://github.com/NixOS/nixpkgs/commit/274f852cb6c43b30c5a29d607eaf925b570bdb75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/274f852cb6c43b30c5a29d607eaf925b570bdb75..pull/504414/head))
Merge: [`02a2135ce6e74b2af3abba8e2a66732ad3a4dca3`](https://github.com/NixOS/nixpkgs/commit/02a2135ce6e74b2af3abba8e2a66732ad3a4dca3)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23693462017

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.switchbot_cloud

  :white_check_mark: 4 packages built:

- python313Packages.switchbot-api
- python313Packages.switchbot-api.dist
- python314Packages.switchbot-api
- python314Packages.switchbot-api.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.switchbot_cloud
<pre>Running phase: installCheckPhase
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
pytest flags: -m pytest tests/components/switchbot_cloud --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/switchbot_cloud/conftest.py&#x27;.
tests/components/switchbot_cloud/__init__.py:3: in &lt;module&gt;
    from switchbot_api import Device
/nix/store/66n38bs7s9y4gpvynn0cxravzx3d4jvg-python3.14-switchbot-api-2.11.0/lib/python3.14/site-packages/switchbot_api/__init__.py:17: in &lt;module&gt;
    from Crypto.Cipher import AES
E   ModuleNotFoundError: No module named &#x27;Crypto&#x27;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.switchbot_cloud

  :white_check_mark: 4 packages built:

- python313Packages.switchbot-api
- python313Packages.switchbot-api.dist
- python314Packages.switchbot-api
- python314Packages.switchbot-api.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.switchbot_cloud
<pre>Running phase: installCheckPhase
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
pytest flags: -m pytest tests/components/switchbot_cloud --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/switchbot_cloud/conftest.py&#x27;.
tests/components/switchbot_cloud/__init__.py:3: in &lt;module&gt;
    from switchbot_api import Device
/nix/store/izaf6wpkkil497617ab2xj418p4yyfmz-python3.14-switchbot-api-2.11.0/lib/python3.14/site-packages/switchbot_api/__init__.py:17: in &lt;module&gt;
    from Crypto.Cipher import AES
E   ModuleNotFoundError: No module named &#x27;Crypto&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.switchbot-api
- python313Packages.switchbot-api.dist
- python314Packages.switchbot-api
- python314Packages.switchbot-api.dist
