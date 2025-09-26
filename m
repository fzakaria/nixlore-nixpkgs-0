From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Fri, 26 Sep 2025 23:43:54 +0000
Message-ID: <436579.c3340809112@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3340809112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436579`
Commit: `486eca5f53c7bb1dbe4e29746b90420c2b56e031`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- frigate

  :white_check_mark: 59 packages built:

- gpt2tc
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.gpt-2-simple
- python312Packages.gpt-2-simple.dist
- python312Packages.imgcat
- python312Packages.imgcat.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.tensorflow (python312Packages.tensorflow-bin, python312Packages.tensorflowWithoutCuda)
- python312Packages.tensorflow.dist (python312Packages.tensorflow-bin.dist, python312Packages.tensorflowWithoutCuda.dist)
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tf-keras
- python312Packages.tf-keras.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tflearn
- python312Packages.tflearn.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.gpt-2-simple
- python313Packages.gpt-2-simple.dist
- python313Packages.imgcat
- python313Packages.imgcat.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflowWithCuda
- python313Packages.tensorflowWithCuda.dist
- python313Packages.tf-keras
- python313Packages.tf-keras.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tflearn
- python313Packages.tflearn.dist
- tts
- tts.dist
- witnessme
- witnessme.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `x86_64-linux`

frigate
<pre>  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py&quot;, line 344 in from_call
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py&quot;, line 391 in pytest_make_collect_report
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py&quot;, line 567 in collect_one_node
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 839 in _collect_one_node
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 974 in genitems
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 813 in perform_collect
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 353 in pytest_collection
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  ...

Extension modules: playhouse._sqlite_ext, greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_clocal, gevent._gevent_cqueue, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, _ruamel_yaml, markupsafe._speedups, _cffi_backend, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, google._upb._message, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5py._npystrings, h5py._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5o, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5l, h5py._selector, scipy._lib._ccallback_c, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.sparse._sparsetools, _csparsetools, _cyutility, scipy._cyutility, scipy.sparse._csparsetools, PIL._imaging (total: 65)
/nix/store/g39sc31im41rn8zmsa76yrpjiqkxg1sw-pytest-check-hook/nix-support/setup-hook: line 23:   542 Segmentation fault         (core dumped) /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>
