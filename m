From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcore: 1.12.39 -> 1.13.2
Date: Tue, 19 May 2026 21:26:52 +0000
Message-ID: <522064.c4492190984@nixpkgs.nixlore.dev>
In-Reply-To: <522064@nixpkgs.nixlore.dev>
References: <522064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522064#issuecomment-4492190984
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522064`
Commit: `5c787a41bfff028afb5681081760ddfb50d61395`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python314Packages.blackjax
- python314Packages.blackjax.dist

  :white_check_mark: 44 packages built:

- ghdorker
- ghdorker.dist
- python313Packages.apswutils
- python313Packages.apswutils.dist
- python313Packages.execnb
- python313Packages.execnb.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastcore
- python313Packages.fastcore.dist
- python313Packages.fastdownload
- python313Packages.fastdownload.dist
- python313Packages.fastgit
- python313Packages.fastgit.dist
- python313Packages.fasthtml
- python313Packages.fasthtml.dist
- python313Packages.fastlite
- python313Packages.fastlite.dist
- python313Packages.fastprogress
- python313Packages.fastprogress.dist
- python313Packages.ghapi
- python313Packages.ghapi.dist
- python313Packages.nbdev
- python313Packages.nbdev.dist
- python314Packages.apswutils
- python314Packages.apswutils.dist
- python314Packages.execnb
- python314Packages.execnb.dist
- python314Packages.fastcore
- python314Packages.fastcore.dist
- python314Packages.fastdownload
- python314Packages.fastdownload.dist
- python314Packages.fastgit
- python314Packages.fastgit.dist
- python314Packages.fasthtml
- python314Packages.fasthtml.dist
- python314Packages.fastlite
- python314Packages.fastlite.dist
- python314Packages.fastprogress
- python314Packages.fastprogress.dist
- python314Packages.ghapi
- python314Packages.ghapi.dist
- python314Packages.nbdev
- python314Packages.nbdev.dist

---

Error logs: `x86_64-linux`

python313Packages.blackjax
<pre>worker &#x27;gw6&#x27; crashed while running &#x27;tests/mcmc/test_trajectory.py::TrajectoryTest::test_dynamic_progressive_equal_recursive&#x27;
____________________________ tests/vi/test_svgd.py _____________________________
[gw13] linux -- Python 3.13.12 /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13
worker &#x27;gw13&#x27; crashed while running &#x27;tests/vi/test_svgd.py::SVGDUnitTest::test_build_kernel_step_output_shape&#x27;
_________________________ tests/vi/test_pathfinder.py __________________________
[gw15] linux -- Python 3.13.12 /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13
worker &#x27;gw15&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::PathfinderApproximateTest::test_state_has_finite_elbo&#x27;
_________________________ tests/vi/test_pathfinder.py __________________________
[gw1] linux -- Python 3.13.12 /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13
worker &#x27;gw1&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::PathfinderSampleTest::test_samples_are_finite&#x27;
_________________________ tests/vi/test_pathfinder.py __________________________
[gw2] linux -- Python 3.13.12 /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13
worker &#x27;gw2&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::PathfinderApproximateTest::test_state_position_shape&#x27;
=========================== short test summary info ============================
FAILED tests/mcmc/test_trajectory.py::TrajectoryTest::test_dynamic_progressive_equal_recursive - worker &#x27;gw6&#x27; crashed while running &#x27;tests/mcmc/test_trajectory.py::Trajecto...
FAILED tests/vi/test_svgd.py::SVGDUnitTest::test_build_kernel_step_output_shape - worker &#x27;gw13&#x27; crashed while running &#x27;tests/vi/test_svgd.py::SVGDUnitTest::t...
FAILED tests/vi/test_pathfinder.py::PathfinderApproximateTest::test_state_has_finite_elbo - worker &#x27;gw15&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::Pathfinde...
FAILED tests/vi/test_pathfinder.py::PathfinderSampleTest::test_samples_are_finite - worker &#x27;gw1&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::Pathfinder...
FAILED tests/vi/test_pathfinder.py::PathfinderApproximateTest::test_state_position_shape - worker &#x27;gw2&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::Pathfinder...
============ 5 failed, 706 passed, 1 skipped in 1166.74s (0:19:26) =============</pre>

python314Packages.blackjax
<pre>replacing crashed worker gw2

collecting: 26/27 workers.
collecting: 26/27 workers..............
27 workers [712 items]   .....s............                                                                          [100%]
=================================== FAILURES ===================================
________________________ tests/mcmc/test_trajectory.py _________________________
[gw5] linux -- Python 3.14.3 /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14
worker &#x27;gw5&#x27; crashed while running &#x27;tests/mcmc/test_trajectory.py::TrajectoryTest::test_dynamic_progressive_equal_recursive&#x27;
______________________________ tests/test_util.py ______________________________
[gw9] linux -- Python 3.14.3 /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14
worker &#x27;gw9&#x27; crashed while running &#x27;tests/test_util.py::PSISWeightsTest::test_uniform_ratios_give_uniform_weights__without_jit&#x27;
_________________________ tests/vi/test_pathfinder.py __________________________
[gw2] linux -- Python 3.14.3 /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14
worker &#x27;gw2&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::PathfinderApproximateTest::test_state_position_near_mode&#x27;
=========================== short test summary info ============================
FAILED tests/mcmc/test_trajectory.py::TrajectoryTest::test_dynamic_progressive_equal_recursive - worker &#x27;gw5&#x27; crashed while running &#x27;tests/mcmc/test_trajectory.py::Trajecto...
FAILED tests/test_util.py::PSISWeightsTest::test_uniform_ratios_give_uniform_weights__without_jit - worker &#x27;gw9&#x27; crashed while running &#x27;tests/test_util.py::PSISWeightsTest::te...
FAILED tests/vi/test_pathfinder.py::PathfinderApproximateTest::test_state_position_near_mode - worker &#x27;gw2&#x27; crashed while running &#x27;tests/vi/test_pathfinder.py::Pathfinder...
============ 3 failed, 708 passed, 1 skipped in 1167.53s (0:19:27) =============</pre>
