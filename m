From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.batchgenerators: 0.25 -> 0.25.1; unbreak
Date: Fri, 14 Aug 2026 15:14:04 +0000
Message-ID: <492629.c5294943564@nixpkgs.nixlore.dev>
In-Reply-To: <492629@nixpkgs.nixlore.dev>
References: <492629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492629#issuecomment-5294943564
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492629`
Commit: `d85520cd6b59211cd5289744d42cc27005f80071`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.batchgenerators
- python314Packages.batchgenerators

---

python313Packages.batchgenerators
<pre>    from scipy.ndimage.filters import gaussian_filter, gaussian_gradient_magnitude

batchgenerators/augmentations/utils.py:20
  /build/source/batchgenerators/augmentations/utils.py:20: DeprecationWarning: Please import `gaussian_gradient_magnitude` from the `scipy.ndimage` namespace; the `scipy.ndimage.filters` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.filters import gaussian_filter, gaussian_gradient_magnitude

batchgenerators/augmentations/utils.py:21
  /build/source/batchgenerators/augmentations/utils.py:21: DeprecationWarning: Please import `grey_dilation` from the `scipy.ndimage` namespace; the `scipy.ndimage.morphology` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.morphology import grey_dilation

batchgenerators/augmentations/utils.py:23
  /build/source/batchgenerators/augmentations/utils.py:23: DeprecationWarning: Please import `label` from the `scipy.ndimage` namespace; the `scipy.ndimage.measurements` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.measurements import label as lb

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_resample_augmentations.py::TestAugmentResample::test_augment_resample - TypeError: reshape() got an unexpected keyword argument &#x27;newshape&#x27;
FAILED tests/test_resample_augmentations.py::TestAugmentResample::test_augment_resample_channel - TypeError: reshape() got an unexpected keyword argument &#x27;newshape&#x27;
FAILED tests/test_resample_augmentations.py::TestAugmentResample::test_augment_resample_upsample - TypeError: reshape() got an unexpected keyword argument &#x27;newshape&#x27;
============= 3 failed, 64 passed, 4 warnings in 355.32s (0:05:55) =============</pre>

python314Packages.batchgenerators
<pre>    from scipy.ndimage.filters import gaussian_filter, gaussian_gradient_magnitude

batchgenerators/augmentations/utils.py:20
  /build/source/batchgenerators/augmentations/utils.py:20: DeprecationWarning: Please import `gaussian_gradient_magnitude` from the `scipy.ndimage` namespace; the `scipy.ndimage.filters` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.filters import gaussian_filter, gaussian_gradient_magnitude

batchgenerators/augmentations/utils.py:21
  /build/source/batchgenerators/augmentations/utils.py:21: DeprecationWarning: Please import `grey_dilation` from the `scipy.ndimage` namespace; the `scipy.ndimage.morphology` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.morphology import grey_dilation

batchgenerators/augmentations/utils.py:23
  /build/source/batchgenerators/augmentations/utils.py:23: DeprecationWarning: Please import `label` from the `scipy.ndimage` namespace; the `scipy.ndimage.measurements` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.measurements import label as lb

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_resample_augmentations.py::TestAugmentResample::test_augment_resample - TypeError: reshape() got an unexpected keyword argument &#x27;newshape&#x27;
FAILED tests/test_resample_augmentations.py::TestAugmentResample::test_augment_resample_channel - TypeError: reshape() got an unexpected keyword argument &#x27;newshape&#x27;
FAILED tests/test_resample_augmentations.py::TestAugmentResample::test_augment_resample_upsample - TypeError: reshape() got an unexpected keyword argument &#x27;newshape&#x27;
============= 3 failed, 64 passed, 4 warnings in 420.45s (0:07:00) =============</pre>
