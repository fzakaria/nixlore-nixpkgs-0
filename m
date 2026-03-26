From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.w3lib: 2.3.1 -> 2.4.0
Date: Thu, 26 Mar 2026 16:37:57 +0000
Message-ID: <493956.c4136477945@nixpkgs.nixlore.dev>
In-Reply-To: <493956@nixpkgs.nixlore.dev>
References: <493956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493956#issuecomment-4136477945
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493956`
Commit: `9d5f2f3f289ccaeb6613f62cfb8883d1799d8e2f`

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

  :white_check_mark: 118 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- cewler
- cewler.dist
- changedetection-io
- changedetection-io.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- humblebundle-downloader
- humblebundle-downloader.dist
- invoice2data
- invoice2data.dist
- komikku
- lacus
- lacus.dist
- marge-bot
- marge-bot.dist
- mealie
- mealie.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.itemloaders
- python313Packages.itemloaders.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.parsel
- python313Packages.parsel.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist
- python313Packages.secure
- python313Packages.secure.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.w3lib
- python313Packages.w3lib.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.dateparser
- python314Packages.dateparser.dist
- python314Packages.extruct
- python314Packages.extruct.dist
- python314Packages.georss-ign-sismologia-client
- python314Packages.georss-ign-sismologia-client.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.htmldate
- python314Packages.htmldate.dist
- python314Packages.itemloaders
- python314Packages.itemloaders.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.maya
- python314Packages.maya.dist
- python314Packages.parsel
- python314Packages.parsel.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.prometheus-api-client
- python314Packages.prometheus-api-client.dist
- python314Packages.python-binance
- python314Packages.python-binance.dist
- python314Packages.recipe-scrapers
- python314Packages.recipe-scrapers.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- python314Packages.scrapy
- python314Packages.scrapy.dist
- python314Packages.secure
- python314Packages.secure.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- python314Packages.w3lib
- python314Packages.w3lib.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- tandoor-recipes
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
<pre>Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/b7dl8ibsdvnjblnvaywd1jl6yaaq3ziw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: requires_python</pre>

prefect
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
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
========================= 1 warning, 1 error in 0.28s ==========================</pre>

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
========================= 1 warning, 1 error in 0.29s ==========================</pre>
