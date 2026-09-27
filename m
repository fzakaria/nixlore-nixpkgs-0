From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: fix local bup special remotes with bup 0.34
Date: Sun, 27 Sep 2026 10:49:01 +0000
Message-ID: <566678.c5855177277@nixpkgs.nixlore.dev>
In-Reply-To: <566678@nixpkgs.nixlore.dev>
References: <566678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566678#issuecomment-5855177277
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566678`
Commit: `ae1d7784c109a8ec0617fe03835d8de1dbe244ff`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- datalad-gooey (python314Packages.datalad-gooey)
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next

  :white_check_mark: 8 packages built:

- datalad
- git-annex (haskellPackages.git-annex)
- python313Packages.datalad
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.git-annex-adapter
- python314Packages.heudiconv

---

python313Packages.datalad-next
<pre>============================= test session starts ==============================
platform darwin -- Python 3.13.15, pytest-9.1.1, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-3258-3571306975/source
configfile: pyproject.toml
collecting ...
collecting 2 items
collecting 336 items / 2 errors
collecting 337 items / 2 errors
collected 368 items / 2 errors / 35 deselected / 333 selected

==================================== ERRORS ====================================
__ ERROR collecting datalad_next/patches/tests/test_create_sibling_ghlike.py ___
&#x27;flaky&#x27; not found in `markers` configuration option
___________ ERROR collecting datalad_next/patches/tests/test_push.py ___________
&#x27;ai_generated&#x27; not found in `markers` configuration option
=========================== short test summary info ============================
ERROR datalad_next/patches/tests/test_create_sibling_ghlike.py - Failed: &#x27;flaky&#x27; not found in `markers` configuration option
ERROR datalad_next/patches/tests/test_push.py - Failed: &#x27;ai_generated&#x27; not found in `markers` configuration option
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 35 deselected, 2 errors in 2.06s =======================</pre>

python314Packages.datalad-next
<pre>============================= test session starts ==============================
platform darwin -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-3258-3571306978/source
configfile: pyproject.toml
collecting ...
collecting 2 items
collecting 277 items / 2 errors
collecting 347 items / 2 errors
collected 368 items / 2 errors / 35 deselected / 333 selected

==================================== ERRORS ====================================
__ ERROR collecting datalad_next/patches/tests/test_create_sibling_ghlike.py ___
&#x27;flaky&#x27; not found in `markers` configuration option
___________ ERROR collecting datalad_next/patches/tests/test_push.py ___________
&#x27;ai_generated&#x27; not found in `markers` configuration option
=========================== short test summary info ============================
ERROR datalad_next/patches/tests/test_create_sibling_ghlike.py - Failed: &#x27;flaky&#x27; not found in `markers` configuration option
ERROR datalad_next/patches/tests/test_push.py - Failed: &#x27;ai_generated&#x27; not found in `markers` configuration option
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 35 deselected, 2 errors in 1.90s =======================</pre>
