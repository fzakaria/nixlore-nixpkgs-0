From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Fri, 17 Apr 2026 23:44:35 +0000
Message-ID: <505852.c4271991900@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#issuecomment-4271991900
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#505852](https://github.com/NixOS/nixpkgs/pull/505852)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505852`
Commit: [`381c2d9d1fc04a8b591e61d0b56b7b4f162d8481`](https://github.com/NixOS/nixpkgs/commit/381c2d9d1fc04a8b591e61d0b56b7b4f162d8481) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/381c2d9d1fc04a8b591e61d0b56b7b4f162d8481..pull/505852/head))
Merge: [`e9ff2154299dd2c84626449190a7f7a937cda49b`](https://github.com/NixOS/nixpkgs/commit/e9ff2154299dd2c84626449190a7f7a937cda49b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24578923292

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python314Packages.atopile
- python314Packages.atopile.dist

  :white_check_mark: 36 packages built:

- interactive-html-bom
- interactive-html-bom-inti-cmnb
- interactive-html-bom.dist
- kibot
- kibot.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicad9
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- python313Packages.error-helper
- python313Packages.error-helper.dist
- python313Packages.kiauto
- python313Packages.kiauto.dist
- python313Packages.kicad
- python313Packages.kicad9
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
- python314Packages.kiauto
- python314Packages.kiauto.dist
- python314Packages.kicad
- python314Packages.kicad9
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist

---

Error logs: `x86_64-linux`

atopile
<pre>  /nix/store/gsjra57zica8ccmvk585hbqrzlh1q35y-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/gsjra57zica8ccmvk585hbqrzlh1q35y-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/gsjra57zica8ccmvk585hbqrzlh1q35y-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/gsjra57zica8ccmvk585hbqrzlh1q35y-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_loooooong_chain - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 2 failed, 1343 passed, 26 skipped, 21 xfailed, 4 warnings in 173.54s (0:02:53) =</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/hzzrbpv1m46yfznxqf538bp6blac20qf-python3.14-hypothesis-6.150.2/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/hzzrbpv1m46yfznxqf538bp6blac20qf-python3.14-hypothesis-6.150.2/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/hzzrbpv1m46yfznxqf538bp6blac20qf-python3.14-hypothesis-6.150.2/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/hzzrbpv1m46yfznxqf538bp6blac20qf-python3.14-hypothesis-6.150.2/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 1 failed, 1344 passed, 26 skipped, 21 xfailed, 4 warnings in 144.95s (0:02:24) =</pre>

---
### `aarch64-linux`

  :white_check_mark: 40 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- interactive-html-bom
- interactive-html-bom-inti-cmnb
- interactive-html-bom.dist
- kibot
- kibot.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicad9
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- python313Packages.error-helper
- python313Packages.error-helper.dist
- python313Packages.kiauto
- python313Packages.kiauto.dist
- python313Packages.kicad
- python313Packages.kicad9
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
- python314Packages.kiauto
- python314Packages.kiauto.dist
- python314Packages.kicad
- python314Packages.kicad9
- python314Packages.kicadcliwrapper
- python314Packages.kicadcliwrapper.dist
- python314Packages.pcbnewtransition
- python314Packages.pcbnewtransition.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.error-helper
- python313Packages.error-helper.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.error-helper
- python313Packages.error-helper.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
