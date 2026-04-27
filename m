From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Mon, 27 Apr 2026 13:03:59 +0000
Message-ID: <485564.c4327182953@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-4327182953
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485564`
Commit: `2e856a6efef189212218ed3ed8473f48c11a3cba`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 10 packages failed to build:

- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist

  :white_check_mark: 18 packages built:

- collabora-desktop
- collabora-online
- convertx
- gotenberg
- gotenberg.hyphen
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-collabora-coda
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- nixpkgs-manual
- unoconv

---

Error logs: `x86_64-linux`

python313Packages.paperwork-backend
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 34.510s

FAILED (failures=3, skipped=1)</pre>

python314Packages.paperwork-backend
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 34.590s

FAILED (failures=3, skipped=1)</pre>
