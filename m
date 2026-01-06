From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blosc2: 3.11.1 -> 3.12.2; python3Package.mne: disable failing test on Python 3.14
Date: Tue, 06 Jan 2026 03:16:32 +0000
Message-ID: <477340.c3712946531@nixpkgs.nixlore.dev>
In-Reply-To: <477340@nixpkgs.nixlore.dev>
References: <477340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477340#issuecomment-3712946531
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477340`
Commit: `844735ff6ec6976255c0a5f186471ef11e1a8400`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.pyseries
- python314Packages.pyseries.dist

  :white_check_mark: 81 packages built:

- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- meshtastic
- meshtastic.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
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
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.apptools
- python314Packages.apptools.dist
- python314Packages.blosc2
- python314Packages.blosc2.dist
- python314Packages.deepdish
- python314Packages.deepdish.dist
- python314Packages.envisage
- python314Packages.envisage.dist
- python314Packages.flammkuchen
- python314Packages.flammkuchen.dist
- python314Packages.h5io
- python314Packages.h5io.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.mdtraj
- python314Packages.mdtraj.dist
- python314Packages.mne
- python314Packages.mne.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.tables
- python314Packages.tables.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

python313Packages.clu
<pre>    new_node = getattr(to, cls)()

clu/metrics_test.py::MetricsTest::test_loss_std
  /nix/store/z3m8v1agl6vpka9p1xk03b7ra28lpcsb-python3.13-jax-0.8.2/lib/python3.13/site-packages/jax/_src/api_util.py:83: DeprecationWarning: Passing arguments &#x27;a&#x27;, &#x27;a_min&#x27; or &#x27;a_max&#x27; to jax.numpy.clip is deprecated. Please use &#x27;arr&#x27;, &#x27;min&#x27; or &#x27;max&#x27; respectively instead.
    ans = f(*py_args, **py_kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED clu/periodic_actions_test.py::PeriodicCallbackTest::test_async_execution - AssertionError: Lists differ: [0, 2, 1, 3] != [0, 1, 2, 3]

First differing element 1:
2
1

- [0, 2, 1, 3]
?        ---

+ [0, 1, 2, 3]
?     +++
==== 1 failed, 328 passed, 11 skipped, 1 deselected, 518 warnings in 13.04s ====</pre>
