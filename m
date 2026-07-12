From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.seaborn: disable flaky test on Darwin
Date: Sun, 12 Jul 2026 19:02:57 +0000
Message-ID: <541124.c4952386929@nixpkgs.nixlore.dev>
In-Reply-To: <541124@nixpkgs.nixlore.dev>
References: <541124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541124#issuecomment-4952386929
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541124 --checkout commit`
Commit: `23c12980be11e7e08746b7bdb44b371d2d9e4e3c`

---
### `aarch64-darwin`

  :x: 17 packages failed to build:

- obliteratus
- optiland
- py-wacz (python314Packages.wacz)
- python313Packages.niworkflows
- python313Packages.optiland
- python313Packages.pandera
- python313Packages.pyseries
- python313Packages.svgdigitizer
- python313Packages.swcgeom
- python313Packages.wacz
- python313Packages.ydata-profiling
- python314Packages.niworkflows
- python314Packages.optiland
- python314Packages.pandera
- python314Packages.pyseries
- python314Packages.svgdigitizer
- python314Packages.swcgeom

  :white_check_mark: 27 packages built:

- python313Packages.aerosandbox
- python313Packages.csvw
- python313Packages.frictionless
- python313Packages.inequality
- python313Packages.momepy
- python313Packages.neuralfoil
- python313Packages.pingouin
- python313Packages.pycm
- python313Packages.scikit-posthocs
- python313Packages.seaborn
- python313Packages.segments
- python313Packages.sphinx-gallery
- python313Packages.ultralytics
- python314Packages.aerosandbox
- python314Packages.csvw
- python314Packages.frictionless
- python314Packages.inequality
- python314Packages.momepy
- python314Packages.neuralfoil
- python314Packages.pingouin
- python314Packages.pycm
- python314Packages.scikit-posthocs
- python314Packages.seaborn
- python314Packages.segments
- sphinx-gallery (python314Packages.sphinx-gallery)
- ultralytics (python314Packages.ultralytics)
- visidata

---

Error logs: `aarch64-darwin`

obliteratus
<pre>tests/test_abliterate.py::TestSAEAbliteration::test_sae_directions_unit_norm
  /nix/var/nix/b/744scn8675ng5vxj3g6dxqgd8i/source/tests/test_abliterate.py:1134: UserWarning: SAE held-out reconstruction MSE (1.1633) exceeds quality threshold (0.1). SAE-derived refusal directions may be unreliable due to overfitting or insufficient training data (26 train / 6 test samples). Consider increasing prompt count or reducing expansion factor.
    sae = train_sae(harmful + harmless, hidden, expansion=2, n_epochs=10)

tests/test_new_analysis_modules.py::TestSAEDecompositionPipeline::test_cumulative_reduction_monotonic
  /nix/var/nix/b/744scn8675ng5vxj3g6dxqgd8i/source/obliteratus/analysis/sae_abliteration.py:450: UserWarning: SAE held-out reconstruction MSE (0.1134) exceeds quality threshold (0.1). SAE-derived refusal directions may be unreliable due to overfitting or insufficient training data (48 train / 12 test samples). Consider increasing prompt count or reducing expansion factor.
    sae = train_sae(

tests/test_new_analysis_modules.py::TestSAEDecompositionPipeline::test_format_report
  /nix/var/nix/b/744scn8675ng5vxj3g6dxqgd8i/source/obliteratus/analysis/sae_abliteration.py:450: UserWarning: SAE held-out reconstruction MSE (0.1090) exceeds quality threshold (0.1). SAE-derived refusal directions may be unreliable due to overfitting or insufficient training data (32 train / 8 test samples). Consider increasing prompt count or reducing expansion factor.
    sae = train_sae(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_abliterate.py::TestSAEAbliteration::test_sae_train_and_reconstruct - RuntimeError: Tensor for argument input is on cpu but expected on mps
FAILED tests/test_abliterate.py::TestActivationCollection::test_collect_activations - AssertionError: assert 1 == 2
FAILED tests/test_abliterate.py::TestDistillSVD::test_multi_direction_svd - assert 1 == 2
====== 3 failed, 834 passed, 7 deselected, 5 warnings in 91.90s (0:01:31) ======
** On entry to SLASCL, parameter number  4 had an illegal value
** On entry to SLASCL, parameter number  5 had an illegal value</pre>

python313Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/assets/template_basic.svg&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built svgdigitizer-0.14.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.14.4-py3-none-any.whl
  - astropy&lt;8,&gt;=5 not satisfied by version 8.0.0</pre>

python313Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built swcgeom-0.21.5-cp313-cp313-macosx_14_0_arm64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp313-cp313-macosx_14_0_arm64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.26</pre>

python314Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built swcgeom-0.21.5-cp314-cp314-macosx_14_0_arm64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp314-cp314-macosx_14_0_arm64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.26</pre>
