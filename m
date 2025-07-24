From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.53.1 -> 1.54.1
Date: Thu, 24 Jul 2025 17:16:58 +0000
Message-ID: <427631.c3114244187@nixpkgs.nixlore.dev>
In-Reply-To: <427631@nixpkgs.nixlore.dev>
References: <427631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427631#issuecomment-3114244187
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427631`
Commit: `ae1aa6751ce85669124f7ad4fd5fd67cb91b52e4`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist

  :white_check_mark: 93 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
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
<pre>checking for references to /build/ in /nix/store/aqa7wp25s6134vgk12ydrhyl7b0gkrrj-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/aqa7wp25s6134vgk12ydrhyl7b0gkrrj-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -e to #!/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5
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
/nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/0innq7d1cybmm4f2v390w1q57a3v3w5m-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/0innq7d1cybmm4f2v390w1q57a3v3w5m-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -e to #!/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11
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
/nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-q72bigsc/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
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
creating '/build/source/dist/.tmp-rlw2_3sd/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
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
