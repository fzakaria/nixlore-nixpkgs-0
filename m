From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rapidfuzz: 3.14.5 -> 3.14.6
Date: Mon, 26 Oct 2026 01:07:37 +0000
Message-ID: <578903.c6405963087@nixpkgs.nixlore.dev>
In-Reply-To: <578903@nixpkgs.nixlore.dev>
References: <578903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578903#issuecomment-6405963087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578903`
Commit: `f5c7122578725a7fe51a8dc3e6a8e070d43f0dc6`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 13 packages failed to build:

- eyewitness
- mov-cli
- librelane
- python313Packages.epitran
- python313Packages.executorch
- python313Packages.panphon
- python313Packages.unsloth-zoo
- python313Packages.unsloth
- python314Packages.epitran
- python314Packages.panphon
- python314Packages.unsloth-zoo
- python314Packages.unsloth
- typ2docx

  ✅ 132 packages built:

- atomic-operator
- azure-cli-extensions.rdbms-connect
- calibre-web
- angr-management
- carburetor
- babeldoc
- creds
- gnome-pass-search-provider
- graphify
- gruut
- ibus-engines.uniemoji
- home-assistant-custom-components.closest_intent
- apostrophe
- changedetection-io
- instawow
- knowsmore
- inventree-part-import
- inventree
- minuspod
- minimax-mcp
- mealie
- mvt
- frigate
- osc-cli
- mokuro
- mycli
- nocturne
- pdfding
- poetry
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poeblix
- puddletag
- poetryPlugins.poetry-plugin-export
- pyradio
- pynitrokey
- python313Packages.avwx-engine
- python313Packages.cleo
- python313Packages.attacut
- python313Packages.autofaiss
- python313Packages.comicapi
- owocr
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.deepface
- python313Packages.codecarbon
- paperless-ngx
- python313Packages.jarowinkler
- python313Packages.kfactory
- python313Packages.levenshtein
- python313Packages.gdsfactory
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.llama-stack-client
- python313Packages.cltk
- python313Packages.pdf2docx
- python313Packages.gruut
- python313Packages.pydeprecate
- python313Packages.rapidfuzz
- python313Packages.jiwer
- python313Packages.pynitrokey
- python313Packages.supervision
- python313Packages.pytorch-bench
- python313Packages.syncedlyrics
- python313Packages.torchao
- python313Packages.thefuzz
- python313Packages.trackers
- python313Packages.stix2
- python313Packages.rigour
- python313Packages.ssg
- python313Packages.trytond
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.videocr
- python313Packages.weblate-language-data
- python313Packages.unstructured
- python314Packages.avwx-engine
- python314Packages.autofaiss
- python314Packages.attacut
- python314Packages.cleo
- python313Packages.wiktextract
- python314Packages.comicapi
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.executorch
- python314Packages.jarowinkler
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.gruut
- python314Packages.manga-ocr
- python314Packages.nkdfu
- python313Packages.unstructured-inference
- python314Packages.cltk
- python314Packages.pdf2docx
- python314Packages.pynitrokey
- python314Packages.rapidfuzz
- python314Packages.pydeprecate
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.thefuzz
- python314Packages.rigour
- python314Packages.trackers
- python314Packages.codecarbon
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.trytond
- python314Packages.torchao
- python314Packages.pytorch-bench
- python314Packages.llama-stack-client
- python314Packages.weblate-language-data
- python314Packages.videocr
- python314Packages.unstructured
- python314Packages.wiktextract
- python314Packages.unstructured-inference
- reproto
- spotdl
- streamrip
- tractor
- trytond
- ulauncher
- tauon
- streamcontroller
- whichllm
- wordbook
- xsstrike
- unstructured-api
- tandoor-recipes
- rimsort
- weblate

---

Error logs: `x86_64-linux`

mov-cli
<pre>stripping (with command strip and flags -S -p) in /nix/store/z8z5bdf7z2rvqg0p654l4h2bm30d26fn-python3.14-mov-cli-4.4.19/lib /nix/store/z8z5bdf7z2rvqg0p654l4h2bm30d26fn-python3.14-mov-cli-4.4.19/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/z8z5bdf7z2rvqg0p654l4h2bm30d26fn-python3.14-mov-cli-4.4.19/bin/mov-cli&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --prefix PATH : /nix/store/8280gf6l76z9gqb1hwk3c29ivskspjl2-ffmpeg-9.0.2-bin/bin:/nix/store/8x6j5jhyfhd4fz5b2nzihx7qf0ggyhja-fzf-0.74.5/bin:/nix/store/9lm81xd8i3wvr4dh3qqf9in4lm85n06a-mpv-with-scripts-0.41.0/bin
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

python313Packages.executorch
<pre>DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:graph_capture.py:428
DEBUG    torch.__trace:graph_capture.py:446
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:graph_capture.py:428
DEBUG    torch.__trace:graph_capture.py:446
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:utils.py:2363
DEBUG    torch.__trace:graph_capture.py:428
DEBUG    torch.__trace:graph_capture.py:446
DEBUG    torch.__trace:utils.py:2363
INFO     root:_program.py:2016 Saved exported program to /build/tmp1sieatgc/model.pte
=========================== short test summary info ============================
FAILED devtools/inspector/tests/inspector_test.py::TestInspector::test_transformer_block_xnnpack_numeric_gap_within_tolerance - AssertionError
= 1 failed, 2577 passed, 122 skipped, 19 deselected, 1 xfailed in 2710.78s (0:45:10) =</pre>

python313Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/test/test_support.py&quot;, line 874, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/test/test_support.py&quot;, line 862, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 5.159s

FAILED (failures=14, errors=4, skipped=2)</pre>

python313Packages.unsloth-zoo
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
unpacking source archive /nix/store/99jzcm0b4jgbnxx7idnix2gw4n89lzp3-unsloth_zoo-2026.8.13.tar.gz
source root is unsloth_zoo-2026.8.13
setting SOURCE_DATE_EPOCH to timestamp 1787239507 of file &quot;unsloth_zoo-2026.8.13/setup.cfg&quot;
Running phase: patchPhase
applying patch /nix/store/nn8y04b75gpbqcvbs24kzjcpmwwaz4k7-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 FAILED at 90.
Hunk #2 FAILED at 275.
2 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>

python314Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/test/test_support.py&quot;, line 897, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/test/test_support.py&quot;, line 885, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 6.440s

FAILED (failures=12, errors=4, skipped=2)</pre>

typ2docx
<pre>   Compiling typ2docx v0.8.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 20m 30s
📦 Including files matching &quot;convert.py&quot;
📦 Including files matching &quot;export.js&quot;
📦 Including files matching &quot;main.py&quot;
📦 Including files matching &quot;merge.ps1&quot;
📦 Including files matching &quot;merge.sh&quot;
📦 Including files matching &quot;merge.xslt&quot;
📦 Including files matching &quot;pdfservices.py&quot;
📦 Including files matching &quot;preamble.typ&quot;
📦 Including files matching &quot;saxon.py&quot;
📦 Including files matching &quot;typ2docx.js&quot;
📦 Including files matching &quot;utils.py&quot;
📦 Built wheel for CPython 3.14 to /build/source/dist/typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 20 minutes 34 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
  - click not installed</pre>
