From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.airos: 0.4.4 -> 0.5.3
Date: Fri, 26 Sep 2025 22:19:07 +0000
Message-ID: <446464.c3340669495@nixpkgs.nixlore.dev>
In-Reply-To: <446464@nixpkgs.nixlore.dev>
References: <446464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446464#issuecomment-3340669495
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446464`
Commit: `5586e637b01090543b257bc6bd4dadd12c1edd36`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.airos

  :white_check_mark: 2 packages built:

- python313Packages.airos
- python313Packages.airos.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.airos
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
pytest flags: -m pytest tests/components/airos --ignore-glob=tests/hassfest --ignore-glob=tests/pylint --ignore-glob=tests/test_circular_imports.py --ignore-glob=tests/components --deselect=tests/test_config.py::test_merge --deselect=tests/util/test_package.py::test_check_package_fragment --deselect=tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup --deselect=tests/test_test_fixtures.py::test_evict_faked_translations --deselect=tests/helpers/test_backup.py::test_async_get_manager --deselect=tests/scripts/test_check_config.py::test_config_platform_valid --deselect=tests/test_data_entry_flow.py::test_section_in_serializer --deselect=tests/test_config_entries.py::test_async_update_entry_unique_id_collision --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/airos/conftest.py&#x27;.
tests/components/airos/conftest.py:6: in &lt;module&gt;
    from airos.airos8 import AirOSData
E   ImportError: cannot import name &#x27;AirOSData&#x27; from &#x27;airos.airos8&#x27; (/nix/store/x1q3ygm6nn88gwcvyx68kyi63ii38flc-python3.13-airos-0.5.3/lib/python3.13/site-packages/airos/airos8.py)</pre>
