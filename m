From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "protobuf: 32.1 -> 33.0"
Date: Sun, 23 Nov 2025 14:48:21 +0000
Message-ID: <462737.c3568032921@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737#issuecomment-3568032921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
frigate> pytest flags: -m pytest -k not\ \(test_plus_labelmap\)
frigate> ============================= test session starts ==============================
frigate> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
frigate> rootdir: /build/frigate-0.16.2-source
frigate> configfile: pyproject.toml
frigate> plugins: anyio-4.11.0, typeguard-4.4.4
frigate> collecting ... Fatal Python error: Aborted
frigate> 
frigate> Current thread 0x00007ffff7603740 (most recent call first):
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1321 in create_module
frigate>   File "<frozen importlib._bootstrap>", line 813 in module_from_spec
frigate>   File "<frozen importlib._bootstrap>", line 921 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/q3sbjyjhcay8rljyiwm3vf5m2vxq1qcj-python3.13-openvino-2025.2.1/lib/python3.13/site-packages/openvino/frontend/tensorflow/__init__.py", line 12 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap>", line 1310 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/q3sbjyjhcay8rljyiwm3vf5m2vxq1qcj-python3.13-openvino-2025.2.1/lib/python3.13/site-packages/openvino/tools/ovc/convert_impl.py", line 51 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/q3sbjyjhcay8rljyiwm3vf5m2vxq1qcj-python3.13-openvino-2025.2.1/lib/python3.13/site-packages/openvino/tools/ovc/convert.py", line 9 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/q3sbjyjhcay8rljyiwm3vf5m2vxq1qcj-python3.13-openvino-2025.2.1/lib/python3.13/site-packages/openvino/tools/ovc/__init__.py", line 5 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/q3sbjyjhcay8rljyiwm3vf5m2vxq1qcj-python3.13-openvino-2025.2.1/lib/python3.13/site-packages/openvino/__init__.py", line 107 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.2-source/frigate/detectors/plugins/openvino.py", line 5 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
frigate>   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py", line 88 in import_module
frigate>   File "/build/frigate-0.16.2-source/frigate/detectors/detector_types.py", line 25 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.2-source/frigate/detectors/__init__.py", line 4 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.2-source/frigate/config/__init__.py", line 1 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.2-source/frigate/api/auth.py", line 29 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.2-source/frigate/api/app.py", line 26 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
frigate>   File "/build/frigate-0.16.2-source/frigate/api/fastapi_app.py", line 13 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1027 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.2-source/frigate/test/http_api/base_http_test.py", line 11 in <module>
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py", line 186 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
frigate>   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py", line 88 in import_module
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/pathlib.py", line 587 in import_path
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 498 in importtestmodule
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 551 in _getobj
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 280 in obj
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 567 in _register_setup_module_fixture
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 554 in collect
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 389 in collect
frigate>   File "/nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/runner.py", line 344 in from_call
frigate> 
frigate> Extension modules: playhouse._sqlite_ext, greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_clocal, gevent._gevent_cqueue, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, _ruamel_yaml, markupsafe._speedups, _cffi_backend, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, google._upb._message, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5py._npystrings, h5py._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5o, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5l, h5py._selector, scipy._lib._ccallback_c, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.sparse._sparsetools, _csparsetools, _cyutility, scipy._cyutility, scipy.sparse._csparsetools, PIL._imaging (total: 65)
frigate> /nix/store/53hhz0y5jzlg353n0dxsjx73iyi644xp-pytest-check-hook/nix-support/setup-hook: line 23:   541 Aborted                    (core dumped) /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 "${flagsArray[@]}"
```
