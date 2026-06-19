From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fontpens: 0.3.0 -> 0.4.0
Date: Fri, 19 Jun 2026 17:11:59 +0000
Message-ID: <533118.c4753508521@nixpkgs.nixlore.dev>
In-Reply-To: <533118@nixpkgs.nixlore.dev>
References: <533118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533118#issuecomment-4753508521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533118`
Commit: `a95fcb976497422a1df26883b7d3907470c55543`

---
### `x86_64-linux`

  :x: 53 packages failed to build:

- cantarell-fonts
- fira-math
- fontbakery (python313Packages.fontbakery)
- jetbrains-mono
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- nanoemoji (python313Packages.nanoemoji)
- nomnatong
- noto-fonts-color-emoji
- nototools
- openmoji-black
- openmoji-color
- pixel-code
- python313Packages.afdko
- python313Packages.babelfont
- python313Packages.bumpfontversion
- python313Packages.cffsubr
- python313Packages.collidoscope
- python313Packages.diffenator2
- python313Packages.fontfeatures
- python313Packages.fontmake
- python313Packages.foundrytools
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.notobuilder
- shaperglot (python313Packages.shaperglot)
- python313Packages.statmake
- python313Packages.ufo-extractor
- python313Packages.ufo2ft
- python313Packages.ufomerge
- python313Packages.vttlib
- python314Packages.afdko
- python314Packages.bumpfontversion
- python314Packages.cffsubr
- python314Packages.diffenator2
- python314Packages.fontmake
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.nanoemoji
- python314Packages.shaperglot
- python314Packages.ufo2ft
- python314Packages.vttlib
- serenityos-emoji-font
- signal-desktop
- smc-chilanka
- smc-manjari
- twitter-color-emoji
- whatsapp-emoji-font

  :white_check_mark: 8 packages built:

- python313Packages.booleanoperations
- python313Packages.fontparts
- python313Packages.fontpens
- python313Packages.ufoprocessor
- python314Packages.booleanoperations
- python314Packages.fontparts
- python314Packages.fontpens
- python314Packages.ufoprocessor

---

python313Packages.afdko
<pre>  /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=2181) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args0-dflt-layer.ufo-ufo2.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args0-dflt-layer.ufo-ufo3.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args1-proc-layer.ufo-ufo2.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args1-proc-layer.ufo-ufo3.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_type1_cff[font.pfa-diffmode0] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_type1_cff[font.pfb-diffmode1] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_type1_cff[font.cff-diffmode2] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_otf - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_output_file_option[ufo3.ufo-ufo3-proc-layer.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_output_file_option[font.pfa-font.pfa] - AssertionError: assert False
FAILED tests/makeinstancesufo_test.py::test_ufo3_masters[args0-ufo3regular.ufo] - AssertionError: assert False
FAILED tests/makeinstancesufo_test.py::test_ufo3_masters[args1-ufo3regular.ufo] - AssertionError: assert False
FAILED tests/makeinstancesufo_test.py::test_ufo3_masters[args3-ufo3semibold.ufo] - AssertionError: assert False
FAILED tests/otfautohint_test.py::test_sparse_mmotf - AssertionError: assert False
= 14 failed, 1348 passed, 6 skipped, 172 deselected, 8 xfailed, 755 warnings in 107.39s (0:01:47) =</pre>

python314Packages.afdko
<pre>(cid17852, &quot;MasterSet_Kanji-w599.00&quot;) - WARNING: (cid17852, &quot;MasterSet_Kanji-w599.00&quot;) - WARNING: Stem end is less than start for non-ghost stem, will be removed from set
------------------------------ Captured log call -------------------------------
(cid17290, &quot;MasterSet_Kanji-w599.00&quot;) | WARNING: (cid17290, &quot;MasterSet_Kanji-w599.00&quot;) | WARNING: Stem end is less than start for non-ghost stem, will be removed from set
(cid17852, &quot;MasterSet_Kanji-w599.00&quot;) - WARNING: (cid17852, &quot;MasterSet_Kanji-w599.00&quot;) - WARNING: Stem end is less than start for non-ghost stem, will be removed from set
=========================== short test summary info ============================
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args0-dflt-layer.ufo-ufo2.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args0-dflt-layer.ufo-ufo3.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args1-proc-layer.ufo-ufo2.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_ufo[args1-proc-layer.ufo-ufo3.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_type1_cff[font.pfa-diffmode0] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_type1_cff[font.pfb-diffmode1] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_type1_cff[font.cff-diffmode2] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_remove_overlap_otf - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_output_file_option[ufo3.ufo-ufo3-proc-layer.ufo] - AssertionError: assert False
FAILED tests/checkoutlinesufo_test.py::test_output_file_option[font.pfa-font.pfa] - AssertionError: assert False
FAILED tests/makeinstancesufo_test.py::test_ufo3_masters[args0-ufo3regular.ufo] - AssertionError: assert False
FAILED tests/makeinstancesufo_test.py::test_ufo3_masters[args1-ufo3regular.ufo] - AssertionError: assert False
FAILED tests/makeinstancesufo_test.py::test_ufo3_masters[args3-ufo3semibold.ufo] - AssertionError: assert False
FAILED tests/otfautohint_test.py::test_sparse_mmotf - AssertionError: assert False
= 14 failed, 1348 passed, 6 skipped, 172 deselected, 8 xfailed in 177.67s (0:02:57) =</pre>
