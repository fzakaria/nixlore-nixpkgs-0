From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 10.0.2 -> 10.0.3
Date: Wed, 20 May 2026 22:00:44 +0000
Message-ID: <521752.c4502992526@nixpkgs.nixlore.dev>
In-Reply-To: <521752@nixpkgs.nixlore.dev>
References: <521752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521752#issuecomment-4502992526
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#521752](https://github.com/NixOS/nixpkgs/pull/521752)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521752`
Commit: [`9b6d2af6849bb9dd130d9422fb040c392280f01a`](https://github.com/NixOS/nixpkgs/commit/9b6d2af6849bb9dd130d9422fb040c392280f01a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b6d2af6849bb9dd130d9422fb040c392280f01a..pull/521752/head))
Merge: [`53bf364d99e273bfb8a9681f9244ca74d6208904`](https://github.com/NixOS/nixpkgs/commit/53bf364d99e273bfb8a9681f9244ca74d6208904)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/26141092405

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- interactive-html-bom
- interactive-html-bom.dist
- python314Packages.atopile
- python314Packages.atopile.dist

  :white_check_mark: 18 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- kicad
- kicad-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist

---

Error logs: `x86_64-linux`

interactive-html-bom
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Traceback (most recent call last):
  File &quot;/nix/store/33z3krk0q22fs98km0vibpmizf3ngpfx-interactive-html-bom-2.11.1/bin/.generate_interactive_bom-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/33z3krk0q22fs98km0vibpmizf3ngpfx-interactive-html-bom-2.11.1/lib/python3.13/site-packages/InteractiveHtmlBom/generate_interactive_bom.py&quot;, line 38, in main
    app = wx.App()
  File &quot;/nix/store/dk09j9fwx4jnjizf9ilgxgxbiarysaid-python3.13-wxpython-4.2.4/lib/python3.13/site-packages/wx/core.py&quot;, line 2224, in __init__
    self._BootstrapApp()
    ~~~~~~~~~~~~~~~~~~^^
SystemError: wxEntryStart failed, unable to initialize wxWidgets!  (Is DISPLAY set properly?)

(generate_interactive_bom:310): Gtk-CRITICAL **: 06:54:19.493: _gtk_style_provider_private_get_settings: assertion &#x27;GTK_IS_STYLE_PROVIDER_PRIVATE (provider)&#x27; failed

(generate_interactive_bom:310): Gtk-CRITICAL **: 06:54:19.493: _gtk_style_provider_private_get_settings: assertion &#x27;GTK_IS_STYLE_PROVIDER_PRIVATE (provider)&#x27; failed

(generate_interactive_bom:310): Gtk-CRITICAL **: 06:54:19.493: _gtk_style_provider_private_get_settings: assertion &#x27;GTK_IS_STYLE_PROVIDER_PRIVATE (provider)&#x27; failed
/nix/store/jg7vjgznv1dsmfpagildlp3p3rmbd01r-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 181:   310 Segmentation fault         (core dumped) DISPLAY=:$SERVERNUM XAUTHORITY=$AUTHFILE &quot;$@&quot;</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pnzyjczhd7rhlrhn4l289zcj78p7cdh7-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pnzyjczhd7rhlrhn4l289zcj78p7cdh7-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pnzyjczhd7rhlrhn4l289zcj78p7cdh7-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pnzyjczhd7rhlrhn4l289zcj78p7cdh7-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 1 failed, 1344 passed, 26 skipped, 21 xfailed, 4 warnings in 76.08s (0:01:16) =</pre>

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist
