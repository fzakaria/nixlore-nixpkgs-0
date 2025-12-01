From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.gensim: 4.3.3 -> 4.4.0, python3Packages.cltk: 1.5.0 -> 2.0.4
Date: Mon, 01 Dec 2025 11:57:56 +0000
Message-ID: <462893.c3596136341@nixpkgs.nixlore.dev>
In-Reply-To: <462893@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893#issuecomment-3596136341
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462893`
Commit: [`1af44aa9c9762bbfbaaa9fdad25da51ff3c76c4c`](https://github.com/NixOS/nixpkgs/commit/1af44aa9c9762bbfbaaa9fdad25da51ff3c76c4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1af44aa9c9762bbfbaaa9fdad25da51ff3c76c4c..pull/462893/head))
Merge: [`a947e6b091f7f579ff7097a64c8c3492a052705e`](https://github.com/NixOS/nixpkgs/commit/a947e6b091f7f579ff7097a64c8c3492a052705e)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/19820367657

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist

  :white_check_mark: 28 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.fuzzytm
- python312Packages.fuzzytm.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.fuzzytm
- python313Packages.fuzzytm.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---

Error logs: `x86_64-linux`

python312Packages.graspologic
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 3.4.4
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built graspologic-3.4.4-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/graspologic-3.4.4...OK
Repacking wheel as ./graspologic-3.4.4-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for graspologic-3.4.4-py3-none-any.whl
  - numpy&lt;2.0.0,&gt;=1.26.4 not satisfied by version 2.3.4</pre>

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.fuzzytm
- python312Packages.fuzzytm.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.fuzzytm
- python313Packages.fuzzytm.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

  :white_check_mark: 12 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist

---

Error logs: `x86_64-darwin`

python312Packages.graspologic
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 3.4.4
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built graspologic-3.4.4-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-10755-928380276/source/dist /nix/build/nix-10755-928380276/source
Unpacking to: unpacked/graspologic-3.4.4...OK
Repacking wheel as ./graspologic-3.4.4-py3-none-any.whl...OK
/nix/build/nix-10755-928380276/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for graspologic-3.4.4-py3-none-any.whl
  - numpy&lt;2.0.0,&gt;=1.26.4 not satisfied by version 2.3.4</pre>

python313Packages.gensim
<pre>gensim/test/test_ldaseqmodel.py::TestLdaSeq::test_dtype_backward_compatibility
gensim/test/test_ldaseqmodel.py::TestLdaSeq::test_topic_word
  /nix/build/nix-10755-928380270/source/gensim/models/ldaseqmodel.py:298: RuntimeWarning: divide by zero encountered in scalar divide
    convergence = np.fabs((bound - old_bound) / old_bound)

gensim/test/test_lsimodel.py::TestLsiModel::test_online_transform
gensim/test/test_lsimodel.py::TestLsiModel::test_online_transform
gensim/test/test_lsimodel.py::TestLsiModel::test_online_transform
  /nix/store/cjrkkbblmraxq66qgaa0izq5g51zs928-python3.13-numpy-2.3.4/lib/python3.13/site-packages/numpy/matrixlib/defmatrix.py:1117: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

gensim/test/test_miislita.py: 1 warning
gensim/test/test_sharded_corpus.py: 15 warnings
  /nix/build/nix-10755-928380270/source/gensim/interfaces.py:92: UserWarning: corpus.save() stores only the (tiny) iteration object in memory; to serialize the actual corpus content, use e.g. MmCorpus.serialize(corpus)
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED gensim/test/test_ldamodel.py::TestLdaMulticore::test_passes - AssertionError: 0.23570226039551584 != 0.22941573387056177 within 7 places ...
= 1 failed, 986 passed, 125 skipped, 3 deselected, 1 xfailed, 60 warnings in 2063.62s (0:34:23) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist

  :white_check_mark: 24 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---

Error logs: `aarch64-darwin`

python312Packages.graspologic
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 3.4.4
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built graspologic-3.4.4-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-20762-2699518616/source/dist /nix/build/nix-20762-2699518616/source
Unpacking to: unpacked/graspologic-3.4.4...OK
Repacking wheel as ./graspologic-3.4.4-py3-none-any.whl...OK
/nix/build/nix-20762-2699518616/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for graspologic-3.4.4-py3-none-any.whl
  - numpy&lt;2.0.0,&gt;=1.26.4 not satisfied by version 2.3.4</pre>
