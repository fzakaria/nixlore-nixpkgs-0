From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.auditwheel: 6.4.0 -> 6.4.2
Date: Sun, 03 Aug 2025 15:55:30 +0000
Message-ID: <430603.c3148510603@nixpkgs.nixlore.dev>
In-Reply-To: <430603@nixpkgs.nixlore.dev>
References: <430603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430603#issuecomment-3148510603
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430603`
Commit: `4031404b9030418d0f5366f9049821ba14df2a96`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- pinnwand
- pinnwand.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist

  :white_check_mark: 92 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- auditwheel (python313Packages.auditwheel)
- auditwheel.dist (python313Packages.auditwheel.dist)
- changedetection-io
- changedetection-io.dist
- froide-govplan
- froide-govplan.dist
- lacus
- lacus.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.auditwheel
- python312Packages.auditwheel.dist
- python312Packages.batchspawner
- python312Packages.batchspawner.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.dockerspawner
- python312Packages.dockerspawner.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.jupyterhub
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
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.jupyterhub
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
- python313Packages.shiny
- python313Packages.shiny.dist
- shot-scraper
- shot-scraper.dist
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/w3a3dmbbkc12nqlq7bbildh40rldag55-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/w3a3dmbbkc12nqlq7bbildh40rldag55-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

pinnwand
<pre>test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_download
test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_hex
test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_remove
test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_repaste
test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_show
  /build/source/src/pinnwand/handler/website.py:347: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    if paste.exp_date < datetime.utcnow():

test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_download
  /build/source/src/pinnwand/handler/website.py:486: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    if file.paste.exp_date < datetime.utcnow():

test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_hex
  /build/source/src/pinnwand/handler/website.py:408: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    if file.paste.exp_date < datetime.utcnow():

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_index_post - TimeoutError: Operation timed out after 5 seconds
====== 1 failed, 108 passed, 1 xpassed, 950 warnings in 398.79s (0:06:38) ======</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/qrh2p5l1s8shhlzxdhmk4y7qvwl36339-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/qrh2p5l1s8shhlzxdhmk4y7qvwl36339-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-l0egr10g/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/licenses/LICENSE'
adding 'ldapauthenticator/__init__.py'
adding 'ldapauthenticator/ldapauthenticator.py'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/METADATA'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/entry_points.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/top_level.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

python313Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-hvzu8i3q/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/licenses/LICENSE'
adding 'ldapauthenticator/__init__.py'
adding 'ldapauthenticator/ldapauthenticator.py'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/METADATA'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/entry_points.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/top_level.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>
