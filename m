From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mozart-api: 4.1.1.116.6 -> 5.1.0.247.1
Date: Mon, 10 Nov 2025 10:20:36 +0000
Message-ID: <459663.c3510676919@nixpkgs.nixlore.dev>
In-Reply-To: <459663@nixpkgs.nixlore.dev>
References: <459663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459663#issuecomment-3510676919
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459663`
Commit: `3cebc46bb6aa836cc28df04cd73f56fcf620a632`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.bang_olufsen

  :white_check_mark: 4 packages built:

- python312Packages.mozart-api
- python312Packages.mozart-api.dist
- python313Packages.mozart-api
- python313Packages.mozart-api.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.bang_olufsen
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
pytest flags: -m pytest tests/components/bang_olufsen --ignore-glob=tests/hassfest --ignore-glob=tests/pylint --ignore-glob=tests/test_circular_imports.py --ignore-glob=tests/components --deselect=tests/test_config.py::test_merge --deselect=tests/util/test_package.py::test_check_package_fragment --deselect=tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup --deselect=tests/test_test_fixtures.py::test_evict_faked_translations --deselect=tests/helpers/test_backup.py::test_async_get_manager --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/bang_olufsen/conftest.py&#x27;.
tests/components/bang_olufsen/conftest.py:6: in &lt;module&gt;
    from mozart_api.models import (
E   ImportError: cannot import name &#x27;ListeningModeTrigger&#x27; from &#x27;mozart_api.models&#x27; (/nix/store/jxca7l0hqmyirgqsrmsw050blr35ibwd-python3.13-mozart-api-5.1.0.247.1/lib/python3.13/site-packages/mozart_api/models/__init__.py). Did you mean: &#x27;ListeningModeRef&#x27;?</pre>
