From: "theodorton" <theodorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Thu, 13 Nov 2025 19:47:48 +0000
Message-ID: <460313.c3529452212@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3529452212
X-GitHub-Login: theodorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460313`
Commit: `b619e35c1e7169ef02ce9f1d8fc3dcec2e5b36ab`

---
### `aarch64-darwin`

  :x: 34 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- lacus
- lacus.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.mkdocs-swagger-ui-tag
- python312Packages.mkdocs-swagger-ui-tag.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- theharvester
- theharvester.dist

  :white_check_mark: 33 packages built:

- froide-govplan
- froide-govplan.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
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
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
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
- shot-scraper
- shot-scraper.dist
- urlwatch
- urlwatch.dist

---

Error logs: `aarch64-darwin`

python312Packages.mkdocs-swagger-ui-tag
<pre>            finally:
                sys.stdout.flush()
                sys.stderr.flush()
>               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/ggr93dh15bnkgqnq7x6vlwbgi7d3jips-python3.12-click-8.2.1/lib/python3.12/site-packages/click/testing.py:521: ValueError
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
================= 1 failed, 14 passed, 19 deselected in 6.37s ==================</pre>

python313Packages.mkdocs-swagger-ui-tag
<pre>            finally:
                sys.stdout.flush()
                sys.stderr.flush()
>               stdout = outstreams[0].getvalue()
                         ^^^^^^^^^^^^^^^^^^^^^^^^
E               ValueError: I/O operation on closed file.

/nix/store/y1z6hmh4h32hczgpilph9xwks03q337x-python3.13-click-8.2.1/lib/python3.13/site-packages/click/testing.py:521: ValueError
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
================= 1 failed, 14 passed, 19 deselected in 5.12s ==================</pre>
