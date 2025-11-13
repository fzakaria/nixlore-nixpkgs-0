From: "theodorton" <theodorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Thu, 13 Nov 2025 19:46:06 +0000
Message-ID: <460313.c3529445674@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3529445674
X-GitHub-Login: theodorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460313`
Commit: `b619e35c1e7169ef02ce9f1d8fc3dcec2e5b36ab`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- pentestgpt
- pentestgpt.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.mkdocs-swagger-ui-tag
- python312Packages.mkdocs-swagger-ui-tag.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
- python313Packages.shiny
- python313Packages.shiny.dist

  :white_check_mark: 93 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- lacus
- lacus.dist
- linkwarden
- pinnwand
- pinnwand.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python312Packages.batchspawner
- python312Packages.batchspawner.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.dockerspawner
- python312Packages.dockerspawner.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.jupyterhub
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python312Packages.jupyterhub-systemdspawner
- python312Packages.jupyterhub-systemdspawner.dist
- python312Packages.jupyterhub-tmpauthenticator
- python312Packages.jupyterhub-tmpauthenticator.dist
- python312Packages.jupyterhub.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.playwright
- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python312Packages.playwright.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.pycookiecheat
- python312Packages.pycookiecheat.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- radicle-desktop
- shot-scraper
- shot-scraper.dist
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist

---

Error logs: `x86_64-linux`

python312Packages.mkdocs-swagger-ui-tag
<pre>            finally:
                sys.stdout.flush()
                sys.stderr.flush()
&gt;               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/ack8cvc2q2i9pm5f6ircdwj8if5jznss-python3.12-click-8.2.1/lib/python3.12/site-packages/click/testing.py:521: ValueError
------------------------------ Captured log call -------------------------------
WARNING  root:plugin.py:342 Expecting value: line 1 column 1 (char 0)
WARNING  root:plugin.py:343 Ignore supportedSubmitMethods attribute setting.
WARNING  root:plugin.py:384 Expecting value: line 1 column 1 (char 0)
WARNING  root:plugin.py:385 Ignore additionalQueryStringParams attribute setting.
WARNING  root:plugin.py:342 Attribute supportedSubmitMethods: {} is not a list.
WARNING  root:plugin.py:343 Ignore supportedSubmitMethods attribute setting.
WARNING  root:plugin.py:384 attribute additionalQueryStringParams: [] is not a dict.
WARNING  root:plugin.py:385 Ignore additionalQueryStringParams attribute setting.
=========================== short test summary info ============================
FAILED tests/test_builds.py::test_error - ValueError: I/O operation on closed file.
================= 1 failed, 14 passed, 19 deselected in 1.39s ==================</pre>

python312Packages.shiny
<pre>wrapping `/nix/store/w3ymlppvafyh6xjmapj82ym2d3zc4dym-python3.12-shiny-1.4.0/bin/shiny&#x27;...
Executing pythonRemoveTestsDir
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
Check whether the following modules can be imported: shiny
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_theme_from_brand_base_case_compiles\)\ and\ not\ \(test_chat_message_trimming\) --numprocesses=32
ERROR: &#x27;fixture&#x27; is not a valid asyncio_default_fixture_loop_scope. Valid scopes are: function, class, module, package, session.
</pre>

python313Packages.mkdocs-swagger-ui-tag
<pre>            finally:
                sys.stdout.flush()
                sys.stderr.flush()
&gt;               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/alzyma954kdvpwhhiil5ps3311pk6m02-python3.13-click-8.2.1/lib/python3.13/site-packages/click/testing.py:521: ValueError
------------------------------ Captured log call -------------------------------
WARNING  root:plugin.py:342 Expecting value: line 1 column 1 (char 0)
WARNING  root:plugin.py:343 Ignore supportedSubmitMethods attribute setting.
WARNING  root:plugin.py:384 Expecting value: line 1 column 1 (char 0)
WARNING  root:plugin.py:385 Ignore additionalQueryStringParams attribute setting.
WARNING  root:plugin.py:342 Attribute supportedSubmitMethods: {} is not a list.
WARNING  root:plugin.py:343 Ignore supportedSubmitMethods attribute setting.
WARNING  root:plugin.py:384 attribute additionalQueryStringParams: [] is not a dict.
WARNING  root:plugin.py:385 Ignore additionalQueryStringParams attribute setting.
=========================== short test summary info ============================
FAILED tests/test_builds.py::test_error - ValueError: I/O operation on closed file.
================= 1 failed, 14 passed, 19 deselected in 1.31s ==================</pre>

python313Packages.shiny
<pre>wrapping `/nix/store/qz765ak2xrv32yybdzyjbbgqypziqack-python3.13-shiny-1.4.0/bin/shiny&#x27;...
Executing pythonRemoveTestsDir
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
Check whether the following modules can be imported: shiny
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_theme_from_brand_base_case_compiles\)\ and\ not\ \(test_chat_message_trimming\) --numprocesses=32
ERROR: &#x27;fixture&#x27; is not a valid asyncio_default_fixture_loop_scope. Valid scopes are: function, class, module, package, session.
</pre>
