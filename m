From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.victron-ble{,-ha-parser}: init at 0.9.3 & 0.4.10
Date: Mon, 16 Feb 2026 18:19:23 +0000
Message-ID: <491110.c3909910408@nixpkgs.nixlore.dev>
In-Reply-To: <491110@nixpkgs.nixlore.dev>
References: <491110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491110#issuecomment-3909910408
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491110`
Commit: [`fb14dc9f9efdf75aae439ea4e47690be9a074f32`](https://github.com/NixOS/nixpkgs/commit/fb14dc9f9efdf75aae439ea4e47690be9a074f32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb14dc9f9efdf75aae439ea4e47690be9a074f32..pull/491110/head))
Merge: [`005127a222444c984a1f49c2d1478cd33e596317`](https://github.com/NixOS/nixpkgs/commit/005127a222444c984a1f49c2d1478cd33e596317)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22073276746

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.victron-ble-ha-parser
- python313Packages.victron-ble-ha-parser.dist
- python314Packages.victron-ble-ha-parser
- python314Packages.victron-ble-ha-parser.dist
- tests.home-assistant-component-tests.victron_ble

  :white_check_mark: 4 packages built:

- python313Packages.victron-ble
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble.dist

---

Error logs: `x86_64-linux`

python313Packages.victron-ble-ha-parser
<pre>Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: victron_ble_ha_parser
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

============================ no tests ran in 0.01s =============================</pre>

python314Packages.victron-ble-ha-parser
<pre>Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: victron_ble_ha_parser
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.2, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

============================ no tests ran in 0.01s =============================</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.victron-ble-ha-parser
- python313Packages.victron-ble-ha-parser.dist
- python314Packages.victron-ble-ha-parser
- python314Packages.victron-ble-ha-parser.dist
- tests.home-assistant-component-tests.victron_ble

  :white_check_mark: 4 packages built:

- python313Packages.victron-ble
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble.dist

---

Error logs: `aarch64-linux`

python313Packages.victron-ble-ha-parser
<pre>Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: victron_ble_ha_parser
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

============================ no tests ran in 0.00s =============================</pre>

python314Packages.victron-ble-ha-parser
<pre>Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: victron_ble_ha_parser
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.2, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

============================ no tests ran in 0.00s =============================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.victron-ble
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.victron-ble
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble.dist
