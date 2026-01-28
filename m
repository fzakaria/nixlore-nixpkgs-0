From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.apiflask: init at 3.0.2, search-vulns: 0.8.4 -> 1.0.2
Date: Wed, 28 Jan 2026 15:54:56 +0000
Message-ID: <484746.c3812126353@nixpkgs.nixlore.dev>
In-Reply-To: <484746@nixpkgs.nixlore.dev>
References: <484746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484746#issuecomment-3812126353
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484746`
Commit: `f4d04a946739406850286be64036cf8035500982`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ggshield
- ggshield.dist
- lektor
- lektor.dist
- python313Packages.pygitguardian
- python313Packages.pygitguardian.dist
- python314Packages.pygitguardian
- python314Packages.pygitguardian.dist

  :white_check_mark: 15 packages built:

- python313Packages.apiflask
- python313Packages.apiflask.dist
- python313Packages.marshmallow-dataclass
- python313Packages.marshmallow-dataclass.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python314Packages.apiflask
- python314Packages.apiflask.dist
- python314Packages.marshmallow-dataclass
- python314Packages.marshmallow-dataclass.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- search-vulns
- search-vulns.dist
- tests.home-assistant-component-tests.renault

---

Error logs: `x86_64-linux`

lektor
<pre>tests/test_cli.py::test_build
  /build/source/lektor/db.py:106: ResourceWarning: unclosed database in &lt;sqlite3.Connection object at 0x7ffff292fc40&gt;
    def __init__(self, value, reverse):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/admin/test_api.py::test_invalid_params[previewinfo-params1-invalid1] - assert 200 == 400
FAILED tests/admin/test_api.py::test_add_new_record_bad_request[/../../templates-] - assert 200 == 400
FAILED tests/admin/test_api.py::test_publish - AttributeError: &#x27;_ServerInfoField&#x27; object has no attribute &#x27;context&#x27;
FAILED tests/admin/test_api.py::test_publish_bad_params[params0] - AttributeError: &#x27;_ServerInfoField&#x27; object has no attribute &#x27;context&#x27;
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor New Theme-lektor-theme-new] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor Theme-lektor-theme-theme] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[New Theme-lektor-theme-new] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[New-lektor-theme-new] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Theme-lektor-theme-theme] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor-lektor-theme-lektor] - assert 1 == 0
FAILED tests/test_devcli.py::test_new_theme_varying_names[Lektor Theme New-lektor-theme-new] - assert 1 == 0
= 11 failed, 1616 passed, 42 skipped, 3 deselected, 4 xfailed, 162 warnings in 24.30s =</pre>

python313Packages.pygitguardian
<pre> - Adding .pdm-build/pygitguardian-1.28.0.dist-info/licenses/LICENSE -&gt; pygitguardian-1.28.0.dist-info/licenses/LICENSE
 - Adding pygitguardian/__init__.py -&gt; pygitguardian/__init__.py
 - Adding pygitguardian/client.py -&gt; pygitguardian/client.py
 - Adding pygitguardian/config.py -&gt; pygitguardian/config.py
 - Adding pygitguardian/models.py -&gt; pygitguardian/models.py
 - Adding pygitguardian/models_utils.py -&gt; pygitguardian/models_utils.py
 - Adding pygitguardian/py.typed -&gt; pygitguardian/py.typed
 - Adding pygitguardian-1.28.0.dist-info/RECORD -&gt; pygitguardian-1.28.0.dist-info/RECORD
Successfully built pygitguardian-1.28.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pygitguardian-1.28.0...OK
Repacking wheel as ./pygitguardian-1.28.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pygitguardian-1.28.0-py3-none-any.whl
  - marshmallow&lt;4,&gt;=3.5 not satisfied by version 4.1.2</pre>
