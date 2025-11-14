From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tables: switch to pyproject build system
Date: Fri, 14 Nov 2025 09:46:03 +0000
Message-ID: <461507.c3531861454@nixpkgs.nixlore.dev>
In-Reply-To: <461507@nixpkgs.nixlore.dev>
References: <461507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461507#issuecomment-3531861454
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461507`
Commit: `f42d05488da66722b91b605d9a91bed16b578111`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist

  :white_check_mark: 87 packages built:

- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.h5io
- python312Packages.h5io.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mne
- python312Packages.mne.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

python312Packages.tensorflow-datasets
<pre>tensorflow_datasets/testing/fake_data_generation/smallnorb_test.py::SmallnorbTest::test_write_and_read_int32
tensorflow_datasets/testing/fake_data_generation/smallnorb_test.py::SmallnorbTest::test_write_and_read_uint8
  /build/source/tensorflow_datasets/datasets/smallnorb/smallnorb_dataset_builder.py:189: DeprecationWarning: Conversion of an array with ndim &gt; 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)
    ndim = int(np.frombuffer(s, dtype=int32_dtype, count=1, offset=4))

tensorflow_datasets/core/features/image_feature_test.py: 320 warnings
  /build/source/tensorflow_datasets/core/utils/image_utils.py:190: DeprecationWarning: &#x27;mode&#x27; parameter for changing data types is deprecated and will be removed in Pillow 13 (2026-10-15)
    img = PIL_Image.fromarray(ex, mode=mode)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images10 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images11 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images28 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images29 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images34 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images35 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images4 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images5 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
==== 8 failed, 3332 passed, 588 skipped, 501 warnings in 202.39s (0:03:22) =====</pre>

python313Packages.tensorflow-datasets
<pre>
tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/ccr9rlxxifrjg7wq7rmlzh304gj517r3-python3.13-gast-0.6.0/lib/python3.13/site-packages/gast/astn.py:20: DeprecationWarning: UnaryOp.__init__ missing 1 required positional argument: &#x27;operand&#x27;. This will become an error in Python 3.15.
    new_node = getattr(to, cls)()

tensorflow_datasets/core/features/image_feature_test.py: 320 warnings
  /build/source/tensorflow_datasets/core/utils/image_utils.py:190: DeprecationWarning: &#x27;mode&#x27; parameter for changing data types is deprecated and will be removed in Pillow 13 (2026-10-15)
    img = PIL_Image.fromarray(ex, mode=mode)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images10 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images11 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images28 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images29 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images34 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images35 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images4 - TypeError: Cannot handle this data type: (1, 1, 3), &lt;u2
FAILED tensorflow_datasets/core/features/image_feature_test.py::ImageFeatureTest::test_images5 - TypeError: Cannot handle this data type: (1, 1, 4), &lt;u2
==== 8 failed, 3332 passed, 588 skipped, 713 warnings in 214.29s (0:03:34) =====</pre>
