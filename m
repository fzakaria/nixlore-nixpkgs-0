From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lxml-html-clean: 0.4.3 -> 0.4.4
Date: Sat, 09 May 2026 14:34:17 +0000
Message-ID: <515369.c4412759625@nixpkgs.nixlore.dev>
In-Reply-To: <515369@nixpkgs.nixlore.dev>
References: <515369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515369#issuecomment-4412759625
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515369`
Commit: `57b51411bd1af0dc25a8bd593561251a80ea8eed`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- odoo19
- odoo19.dist

  :x: 2 packages failed to build:

- python314Packages.pywebcopy
- python314Packages.pywebcopy.dist

  :white_check_mark: 57 packages built:

- archivy
- archivy.dist
- blink-qt
- blink-qt.dist
- changedetection-io
- changedetection-io.dist
- gnome-feeds
- mealie
- mealie.dist
- newelle
- odoo18
- odoo18.dist
- offpunk
- offpunk.dist
- open-web-calendar
- open-web-calendar.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.html-sanitizer
- python313Packages.html-sanitizer.dist
- python313Packages.html-text
- python313Packages.html-text.dist
- python313Packages.justext
- python313Packages.justext.dist
- python313Packages.lxml-html-clean
- python313Packages.lxml-html-clean.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.pywebcopy
- python313Packages.pywebcopy.dist
- python313Packages.readability-lxml
- python313Packages.readability-lxml.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python314Packages.extruct
- python314Packages.extruct.dist
- python314Packages.html-sanitizer
- python314Packages.html-sanitizer.dist
- python314Packages.html-text
- python314Packages.html-text.dist
- python314Packages.justext
- python314Packages.justext.dist
- python314Packages.lxml-html-clean
- python314Packages.lxml-html-clean.dist
- python314Packages.newspaper3k
- python314Packages.newspaper3k.dist
- python314Packages.readability-lxml
- python314Packages.readability-lxml.dist
- python314Packages.recipe-scrapers
- python314Packages.recipe-scrapers.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist
- qutebrowser
- qutebrowser.dist
- tandoor-recipes

---

Error logs: `x86_64-linux`

python314Packages.pywebcopy
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pywebcopy
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 121 items

pywebcopy/tests/test_configs.py .....                                    [  4%]
pywebcopy/tests/test_elements.py ...                                     [  6%]
pywebcopy/tests/test_helpers.py ................                         [ 19%]
pywebcopy/tests/test_iterparser.py /nix/store/bndjzqsb3n2473j1q3dcngmpdjsn70yp-pytest-check-hook/nix-support/setup-hook: line 23:   208 Killed                     /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
