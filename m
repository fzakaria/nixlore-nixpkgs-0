From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: 1.3.0 -> 1.4.0
Date: Fri, 27 Mar 2026 05:09:49 +0000
Message-ID: <503902.c4140247339@nixpkgs.nixlore.dev>
In-Reply-To: <503902@nixpkgs.nixlore.dev>
References: <503902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503902#issuecomment-4140247339
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503902`
Commit: [`2c08516a887503f758fc7d474abc42ba19a3b684`](https://github.com/NixOS/nixpkgs/commit/2c08516a887503f758fc7d474abc42ba19a3b684) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c08516a887503f758fc7d474abc42ba19a3b684..pull/503902/head))
Merge: [`aef47736911601e27f92f52862987c8104657aa9`](https://github.com/NixOS/nixpkgs/commit/aef47736911601e27f92f52862987c8104657aa9)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23629741081

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- hydrus
- hydrus.doc
- parsedmarc
- parsedmarc.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python314Packages.asf-search
- python314Packages.asf-search.dist

  :white_check_mark: 85 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- invoice2data
- invoice2data.dist
- komikku
- lacus
- lacus.dist
- marge-bot
- marge-bot.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.secure
- python313Packages.secure.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.dateparser
- python314Packages.dateparser.dist
- python314Packages.georss-ign-sismologia-client
- python314Packages.georss-ign-sismologia-client.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.htmldate
- python314Packages.htmldate.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.maya
- python314Packages.maya.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.prometheus-api-client
- python314Packages.prometheus-api-client.dist
- python314Packages.python-binance
- python314Packages.python-binance.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- python314Packages.secure
- python314Packages.secure.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- tests.home-assistant-component-tests.ign_sismologia
- tests.home-assistant-component-tests.renault
- tests.home-assistant-component-tests.unifiprotect
- timetagger_cli
- timetagger_cli.dist
- tts
- tts.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

parsedmarc
<pre>Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/b7dl8ibsdvnjblnvaywd1jl6yaaq3ziw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: requires_python</pre>

prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/build/prefect-3.5.0/dist /build/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/build/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1
  - whenever&lt;0.10.0,&gt;=0.7.3 not satisfied by version 0.10.0b2</pre>

python313Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/build/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /build/source/tests/Search/test_search.py:185: SyntaxWarning: invalid escape sequence &#x27;\{&#x27;
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.90s ==========================</pre>

python314Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/build/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /build/source/tests/Search/test_search.py:185: SyntaxWarning: &quot;\{&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\{&quot;? A raw string is also an option.
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.90s ==========================</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- parsedmarc
- parsedmarc.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python314Packages.asf-search
- python314Packages.asf-search.dist

  :white_check_mark: 85 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- hydrus
- hydrus.doc
- invoice2data
- invoice2data.dist
- komikku
- lacus
- lacus.dist
- marge-bot
- marge-bot.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.secure
- python313Packages.secure.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.dateparser
- python314Packages.dateparser.dist
- python314Packages.georss-ign-sismologia-client
- python314Packages.georss-ign-sismologia-client.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.htmldate
- python314Packages.htmldate.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.maya
- python314Packages.maya.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.prometheus-api-client
- python314Packages.prometheus-api-client.dist
- python314Packages.python-binance
- python314Packages.python-binance.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- python314Packages.secure
- python314Packages.secure.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- tests.home-assistant-component-tests.ign_sismologia
- tests.home-assistant-component-tests.renault
- tests.home-assistant-component-tests.unifiprotect
- timetagger_cli
- timetagger_cli.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

parsedmarc
<pre>Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/b7dl8ibsdvnjblnvaywd1jl6yaaq3ziw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: requires_python</pre>

prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/build/prefect-3.5.0/dist /build/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/build/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1
  - whenever&lt;0.10.0,&gt;=0.7.3 not satisfied by version 0.10.0b2</pre>

python313Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/build/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /build/source/tests/Search/test_search.py:185: SyntaxWarning: invalid escape sequence &#x27;\{&#x27;
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.49s ==========================</pre>

python314Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/build/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /build/source/tests/Search/test_search.py:185: SyntaxWarning: &quot;\{&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\{&quot;? A raw string is also an option.
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.51s ==========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- marge-bot
- marge-bot.dist
- parsedmarc
- parsedmarc.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.secure
- python313Packages.secure.dist
- python314Packages.asf-search
- python314Packages.asf-search.dist
- python314Packages.maya
- python314Packages.maya.dist
- python314Packages.secure
- python314Packages.secure.dist

  :white_check_mark: 56 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- invoice2data
- invoice2data.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python314Packages.dateparser
- python314Packages.dateparser.dist
- python314Packages.georss-ign-sismologia-client
- python314Packages.georss-ign-sismologia-client.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.htmldate
- python314Packages.htmldate.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.prometheus-api-client
- python314Packages.prometheus-api-client.dist
- python314Packages.python-binance
- python314Packages.python-binance.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- timetagger_cli
- timetagger_cli.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `x86_64-darwin`

parsedmarc
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/b7dl8ibsdvnjblnvaywd1jl6yaaq3ziw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: requires_python</pre>

prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-4610-1082950793/prefect-3.5.0/dist /nix/build/nix-4610-1082950793/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/nix/build/nix-4610-1082950793/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1
  - whenever&lt;0.10.0,&gt;=0.7.3 not satisfied by version 0.10.0b2</pre>

python313Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/nix/build/nix-4610-1082950794/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /nix/build/nix-4610-1082950794/source/tests/Search/test_search.py:185: SyntaxWarning: invalid escape sequence &#x27;\{&#x27;
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.80s ==========================</pre>

python313Packages.maya
<pre>&gt;       link = os.readlink(&quot;/etc/localtime&quot;)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;

/nix/store/m9bzpvgh55hgh13kqbmdkcb4yz2i851m-python3.13-pendulum-3.1.0-unstable-2025-10-28/lib/python3.13/site-packages/pendulum/tz/local_timezone.py:154: PermissionError
=============================== warnings summary ===============================
tests/test_maya.py: 664 warnings
tests/test_maya_interval.py: 530 warnings
  /nix/build/nix-4610-1082950802/source/maya/core.py:250: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    dt = Datetime.utcfromtimestamp(self._epoch)

tests/test_maya.py::test_issue_104
  /nix/build/nix-4610-1082950802/source/tests/test_maya.py:81: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    t = Datetime.utcfromtimestamp(e)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_maya.py::test_slang_time - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
FAILED tests/test_maya.py::test_slang_time_locale - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
========= 2 failed, 268 passed, 7 deselected, 1195 warnings in 10.16s ==========</pre>

python314Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/nix/build/nix-4610-1082950823/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /nix/build/nix-4610-1082950823/source/tests/Search/test_search.py:185: SyntaxWarning: &quot;\{&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\{&quot;? A raw string is also an option.
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 1.82s ==========================</pre>

python314Packages.maya
<pre>&gt;       link = os.readlink(&quot;/etc/localtime&quot;)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;

/nix/store/rmphay28hs1fyrlharkc2hh3rdkph6rj-python3.14-pendulum-3.1.0-unstable-2025-10-28/lib/python3.14/site-packages/pendulum/tz/local_timezone.py:154: PermissionError
=============================== warnings summary ===============================
tests/test_maya.py: 664 warnings
tests/test_maya_interval.py: 530 warnings
  /nix/build/nix-4610-1082950827/source/maya/core.py:250: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    dt = Datetime.utcfromtimestamp(self._epoch)

tests/test_maya.py::test_issue_104
  /nix/build/nix-4610-1082950827/source/tests/test_maya.py:81: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    t = Datetime.utcfromtimestamp(e)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_maya.py::test_slang_time - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
FAILED tests/test_maya.py::test_slang_time_locale - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
========= 2 failed, 268 passed, 7 deselected, 1195 warnings in 11.76s ==========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- hydrus
- hydrus.doc
- marge-bot
- marge-bot.dist
- parsedmarc
- parsedmarc.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.secure
- python313Packages.secure.dist
- python314Packages.asf-search
- python314Packages.asf-search.dist
- python314Packages.maya
- python314Packages.maya.dist
- python314Packages.secure
- python314Packages.secure.dist

  :white_check_mark: 68 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- invoice2data
- invoice2data.dist
- lacus
- lacus.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.dateparser
- python314Packages.dateparser.dist
- python314Packages.georss-ign-sismologia-client
- python314Packages.georss-ign-sismologia-client.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.htmldate
- python314Packages.htmldate.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.prometheus-api-client
- python314Packages.prometheus-api-client.dist
- python314Packages.python-binance
- python314Packages.python-binance.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- timetagger_cli
- timetagger_cli.dist
- tts
- tts.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `aarch64-darwin`

parsedmarc
<pre>Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/b7dl8ibsdvnjblnvaywd1jl6yaaq3ziw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: requires_python</pre>

prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-83105-3458660260/prefect-3.5.0/dist /nix/build/nix-83105-3458660260/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/nix/build/nix-83105-3458660260/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1
  - whenever&lt;0.10.0,&gt;=0.7.3 not satisfied by version 0.10.0b2</pre>

python313Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/nix/build/nix-83105-3458660261/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /nix/build/nix-83105-3458660261/source/tests/Search/test_search.py:185: SyntaxWarning: invalid escape sequence &#x27;\{&#x27;
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.48s ==========================</pre>

python313Packages.maya
<pre>&gt;       link = os.readlink(&quot;/etc/localtime&quot;)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;

/nix/store/zg3gj7r4rq6ryarkmb9k9pjkpxd9nwkh-python3.13-pendulum-3.1.0-unstable-2025-10-28/lib/python3.13/site-packages/pendulum/tz/local_timezone.py:154: PermissionError
=============================== warnings summary ===============================
tests/test_maya.py: 664 warnings
tests/test_maya_interval.py: 530 warnings
  /nix/build/nix-83105-3458660270/source/maya/core.py:250: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    dt = Datetime.utcfromtimestamp(self._epoch)

tests/test_maya.py::test_issue_104
  /nix/build/nix-83105-3458660270/source/tests/test_maya.py:81: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    t = Datetime.utcfromtimestamp(e)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_maya.py::test_slang_time - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
FAILED tests/test_maya.py::test_slang_time_locale - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
========== 2 failed, 268 passed, 7 deselected, 1195 warnings in 4.32s ==========</pre>

python314Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/nix/build/nix-83105-3458660294/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/BaselineSearch/test_baseline_search.py:13: in &lt;module&gt;
    from asf_enumeration import aria_s1_gunw
E   ModuleNotFoundError: No module named &#x27;asf_enumeration&#x27;
=============================== warnings summary ===============================
tests/Search/test_search.py:185
  /nix/build/nix-83105-3458660294/source/tests/Search/test_search.py:185: SyntaxWarning: &quot;\{&quot; is an invalid escape sequence. Such sequences will not work in the future. Did you mean &quot;\\{&quot;? A raw string is also an option.
    ), f&#x27;Found unexpected scene in asf-search module results, {sceneName}\{dict(params)}&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/BaselineSearch/test_baseline_search.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.59s ==========================</pre>

python314Packages.maya
<pre>&gt;       link = os.readlink(&quot;/etc/localtime&quot;)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;

/nix/store/b3s0pspidnmp1bhyfq56bv98nwaj6c8s-python3.14-pendulum-3.1.0-unstable-2025-10-28/lib/python3.14/site-packages/pendulum/tz/local_timezone.py:154: PermissionError
=============================== warnings summary ===============================
tests/test_maya.py: 664 warnings
tests/test_maya_interval.py: 530 warnings
  /nix/build/nix-83105-3458660300/source/maya/core.py:250: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    dt = Datetime.utcfromtimestamp(self._epoch)

tests/test_maya.py::test_issue_104
  /nix/build/nix-83105-3458660300/source/tests/test_maya.py:81: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    t = Datetime.utcfromtimestamp(e)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_maya.py::test_slang_time - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
FAILED tests/test_maya.py::test_slang_time_locale - PermissionError: [Errno 1] Operation not permitted: &#x27;/etc/localtime&#x27;
========== 2 failed, 268 passed, 7 deselected, 1195 warnings in 3.95s ==========</pre>
