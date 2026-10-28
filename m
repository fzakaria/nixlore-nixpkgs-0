From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systembridgeconnector: 5.4.3 -> 5.20.0
Date: Wed, 28 Oct 2026 18:47:21 +0000
Message-ID: <579851.c6477647679@nixpkgs.nixlore.dev>
In-Reply-To: <579851@nixpkgs.nixlore.dev>
References: <579851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579851#issuecomment-6477647679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579851`
Commit: `40caf48d013619f6bc7c0ccf4457964a914ab47f`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.systembridgemodels
- python314Packages.systembridgemodels

  ❌ 1 package failed to build:

- python313Packages.systembridgeconnector

  ✅ 2 packages built:

- python314Packages.systembridgeconnector
- tests.home-assistant-components.system_bridge

---

python313Packages.systembridgeconnector
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: systembridgeconnector
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_execute_command\)\ and\ not\ \(test_get_commands\)\ and\ not\ \(test_get_data\)\ and\ not\ \(test_get_directories\)\ and\ not\ \(test_get_file\)\ and\ not\ \(test_sensors\)\ and\ not\ \(test_system\)\ and\ not\ \(test_update\)\ and\ not\ \(test_wait_for_response_timeout\)
ImportError while loading conftest &#x27;/build/source/connector/python/tests/conftest.py&#x27;.
tests/__init__.py:12: in &lt;module&gt;
    from systembridgeconnector.const import EventSubType, EventType
systembridgeconnector/const.py:9: in &lt;module&gt;
    from .models.modules import Module, ModulesData
systembridgeconnector/models/modules/__init__.py:10: in &lt;module&gt;
    from .desktop import Desktop
systembridgeconnector/models/modules/desktop.py:270: in &lt;module&gt;
    class HyprlandOption:
systembridgeconnector/models/modules/desktop.py:279: in HyprlandOption
    bool: bool | None = None
          ^^^^^^^^^^^
E   TypeError: unsupported operand type(s) for |: &#x27;NoneType&#x27; and &#x27;NoneType&#x27;</pre>
