From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyftpdlib: 2.1.0 -> 2.2.0
Date: Sat, 28 Mar 2026 00:01:06 +0000
Message-ID: <448292.c4146015440@nixpkgs.nixlore.dev>
In-Reply-To: <448292@nixpkgs.nixlore.dev>
References: <448292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448292#issuecomment-4146015440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448292`
Commit: `c1c4b2ab19a6dfebabc15a594bcde21b3988f64f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 100 packages built:

- buildstream
- buildstream.dist
- cewler
- cewler.dist
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- fira-math
- fontbakery (python313Packages.fontbakery)
- fontbakery.dist (python313Packages.fontbakery.dist)
- jetbrains-mono
- linkchecker
- linkchecker.dist
- nanoemoji (python313Packages.nanoemoji)
- nanoemoji.dist (python313Packages.nanoemoji.dist)
- nomnatong
- noto-fonts-color-emoji
- nototools
- nototools.dist
- openllm
- openllm.dist
- openmoji-black
- openmoji-color
- python313Packages.afdko
- python313Packages.afdko.dist
- python313Packages.babelfont
- python313Packages.babelfont.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.bumpfontversion
- python313Packages.bumpfontversion.dist
- python313Packages.cffsubr
- python313Packages.cffsubr.dist
- python313Packages.collidoscope
- python313Packages.collidoscope.dist
- python313Packages.diffenator2
- python313Packages.diffenator2.dist
- python313Packages.fontfeatures
- python313Packages.fontfeatures.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.fs
- python313Packages.fs-s3fs
- python313Packages.fs-s3fs.dist
- python313Packages.fs.dist
- python313Packages.gcp-storage-emulator
- python313Packages.gcp-storage-emulator.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.glyphsets
- python313Packages.glyphsets.dist
- python313Packages.glyphslib
- python313Packages.glyphslib.dist
- python313Packages.glyphtools
- python313Packages.glyphtools.dist
- python313Packages.mutatormath
- python313Packages.mutatormath.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- python313Packages.psautohint
- python313Packages.psautohint.dist
- python313Packages.pyfatfs
- python313Packages.pyfatfs.dist
- python313Packages.pyftpdlib
- python313Packages.pyftpdlib.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist
- shaperglot (python313Packages.shaperglot)
- shaperglot.dist (python313Packages.shaperglot.dist)
- python313Packages.statmake
- python313Packages.statmake.dist
- python313Packages.ufo-extractor
- python313Packages.ufo-extractor.dist
- python313Packages.ufo2ft
- python313Packages.ufo2ft.dist
- ufolint (python313Packages.ufolint)
- ufolint.dist (python313Packages.ufolint.dist)
- python313Packages.ufomerge
- python313Packages.ufomerge.dist
- python313Packages.ufoprocessor
- python313Packages.ufoprocessor.dist
- python313Packages.vttlib
- python313Packages.vttlib.dist
- python314Packages.pyftpdlib
- python314Packages.pyftpdlib.dist
- python314Packages.scrapy
- python314Packages.scrapy.dist
- scap-security-guide
- serenityos-emoji-font
- signal-desktop
- smc-chilanka
- smc-manjari
- styx
- styx.lib
- styx.themes
- twitter-color-emoji
- whatsapp-emoji-font

---

Error logs: `x86_64-linux`

unblob
<pre>Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 25.5.26 in the output of the command /nix/store/sc78njx8s7r8kq90vq0z5lqxkfh0wxf9-unblob-25.5.26/bin/unblob --version
25.5.26
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: unblob
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_all_handlers\[filesystem.extfs\]\) --no-cov
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:6: in &lt;module&gt;
    from unblob.testing import (  # noqa: F401 (module imported but unused)
/nix/store/sc78njx8s7r8kq90vq0z5lqxkfh0wxf9-unblob-25.5.26/lib/python3.13/site-packages/unblob/testing.py:12: in &lt;module&gt;
    from pytest_cov.embed import cleanup_on_sigterm
E   ModuleNotFoundError: No module named &#x27;pytest_cov.embed&#x27;</pre>
