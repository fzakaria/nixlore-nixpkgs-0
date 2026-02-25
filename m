From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.w3lib: 2.3.1 -> 2.4.0
Date: Wed, 25 Feb 2026 20:58:02 +0000
Message-ID: <493956.c3962031566@nixpkgs.nixlore.dev>
In-Reply-To: <493956@nixpkgs.nixlore.dev>
References: <493956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493956#issuecomment-3962031566
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493956`
Commit: `9d5f2f3f289ccaeb6613f62cfb8883d1799d8e2f`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist
- cewler
- cewler.dist
- mealie
- mealie.dist
- parsedmarc
- parsedmarc.dist
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist
- python314Packages.asf-search
- python314Packages.asf-search.dist
- python314Packages.scrapy
- python314Packages.scrapy.dist
- tts
- tts.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 107 packages built:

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
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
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
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/parser.py&#x27;
adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.153.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.153.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.153.1...OK
Repacking wheel as ./aws_sam_cli-1.153.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.153.1-py3-none-any.whl
  - ruamel-yaml~=0.18.16 not satisfied by version 0.19.1</pre>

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

python313Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/build/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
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
========================= 1 warning, 1 error in 0.67s ==========================</pre>

python313Packages.scrapy
<pre>      if x == portrange[1]:
         ^^^^^^^^^^^^^^^^^
  ResourceWarning: unclosed &lt;socket.socket fd=23, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/test_contracts.py::TestContractsManager::test_returns_async
  /build/source/scrapy/contracts/__init__.py:187: RuntimeWarning: coroutine &#x27;DemoSpider.returns_request_async&#x27; was never awaited
    results.addError(case, sys.exc_info())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_commands.py::TestCommandCrawlerProcess::test_project_empty_spider_settings_asyncio - Failed: Command took too much time to complete
FAILED tests/test_crawler.py::TestAsyncCrawlerProcessSubprocess::test_shutdown_forced - pexpect.exceptions.TIMEOUT: &lt;pexpect.popen_spawn.PopenSpawn object at 0x7ff...
FAILED tests/test_command_shell.py::TestInteractiveShell::test_fetch - pexpect.exceptions.TIMEOUT: &lt;pexpect.popen_spawn.PopenSpawn object at 0x7ff...
= 3 failed, 3273 passed, 231 skipped, 19 xfailed, 7 warnings in 343.36s (0:05:43) =</pre>

python314Packages.asf-search
<pre>________ ERROR collecting tests/BaselineSearch/test_baseline_search.py _________
ImportError while importing test module &#x27;/build/source/tests/BaselineSearch/test_baseline_search.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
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
========================= 1 warning, 1 error in 0.82s ==========================</pre>

python314Packages.scrapy
<pre>
  Traceback (most recent call last):
    File &quot;/build/source/scrapy/utils/reactor.py&quot;, line 43, in listen_tcp
      if x == portrange[1]:
         ^^^^^^^^^^^^^^^^^
  ResourceWarning: unclosed &lt;socket.socket fd=22, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/test_contracts.py::TestContractsManager::test_returns_async
  /build/source/scrapy/contracts/__init__.py:187: RuntimeWarning: coroutine &#x27;DemoSpider.returns_request_async&#x27; was never awaited
    results.addError(case, sys.exc_info())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command_shell.py::TestShellCommand::test_response_body - Failed: Command took too much time to complete
= 1 failed, 3180 passed, 211 skipped, 19 xfailed, 8 warnings in 359.34s (0:05:59) =</pre>
