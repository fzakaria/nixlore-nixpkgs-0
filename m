From: "theodorton" <theodorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Tue, 11 Nov 2025 22:16:58 +0000
Message-ID: <460313.c3518925170@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3518925170
X-GitHub-Login: theodorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460313`
Commit: `3939f28eaa01c0baeac4f2f3b7e4b3a180ec6ffc`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.mkdocs-swagger-ui-tag
- python312Packages.mkdocs-swagger-ui-tag.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist

  :white_check_mark: 103 packages built:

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
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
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
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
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
- python313Packages.shiny
- python313Packages.shiny.dist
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

/nix/store/0ps97iv49pdpal2ziybj12rx6fl0b9na-python3.12-click-8.2.1/lib/python3.12/site-packages/click/testing.py:521: ValueError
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
================= 1 failed, 14 passed, 19 deselected in 1.35s ==================</pre>

python313Packages.mkdocs-swagger-ui-tag
<pre>            finally:
                sys.stdout.flush()
                sys.stderr.flush()
&gt;               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/ly55rdnf8iaaw246zq5l677s7k3b0689-python3.13-click-8.2.1/lib/python3.13/site-packages/click/testing.py:521: ValueError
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
================= 1 failed, 14 passed, 19 deselected in 1.28s ==================</pre>
