From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nose2: modernize
Date: Sun, 16 Nov 2025 21:29:30 +0000
Message-ID: <462366.c3539382918@nixpkgs.nixlore.dev>
In-Reply-To: <462366@nixpkgs.nixlore.dev>
References: <462366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462366#issuecomment-3539382918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462366`
Commit: `2855dc7604600db082c72ac01736b2a9ca9c8185`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- blivet-gui
- blivet-gui.dist
- python312Packages.blivet
- python312Packages.blivet.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 115 packages built:

- activitywatch
- aw-notify
- aw-notify.dist
- aw-watcher-afk
- aw-watcher-afk.dist
- aw-watcher-window
- aw-watcher-window.dist
- checkov
- checkov.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- gnomeExtensions.freon
- google-guest-agent
- google-guest-configs
- lxd-image-server
- lxd-image-server.dist
- napalm
- napalm.dist
- nipap (python313Packages.nipap)
- nipap-www
- nipap-www.dist
- nipap.dist (python313Packages.nipap.dist)
- nvme-cli
- nvmet-cli
- nvmet-cli.dist
- pyrosimple
- pyrosimple.dist
- python312Packages.aw-client
- python312Packages.aw-client.dist
- python312Packages.dataclass-factory
- python312Packages.dataclass-factory.dist
- python312Packages.dpath
- python312Packages.dpath.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flask-xml-rpc-re
- python312Packages.flask-xml-rpc-re.dist
- python312Packages.inotify
- python312Packages.inotify.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.nipap
- python312Packages.nipap.dist
- python312Packages.nose2
- python312Packages.nose2.dist
- python312Packages.persist-queue
- python312Packages.persist-queue.dist
- python312Packages.setuptools-dso
- python312Packages.setuptools-dso.dist
- python312Packages.snakemake
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake.dist
- python312Packages.tilequant
- python312Packages.tilequant.dist
- python312Packages.yte
- python312Packages.yte.dist
- python313Packages.aw-client
- python313Packages.aw-client.dist
- python313Packages.dataclass-factory
- python313Packages.dataclass-factory.dist
- python313Packages.dpath
- python313Packages.dpath.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flask-xml-rpc-re
- python313Packages.flask-xml-rpc-re.dist
- python313Packages.inotify
- python313Packages.inotify.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.nose2
- python313Packages.nose2.dist
- python313Packages.persist-queue
- python313Packages.persist-queue.dist
- python313Packages.setuptools-dso
- python313Packages.setuptools-dso.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.tilequant
- python313Packages.tilequant.dist
- python313Packages.yte
- python313Packages.yte.dist
- skytemple
- skytemple.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.blivet
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/28jsah7962429qd6gds6w7fv7ii5g37p-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import arch
  File &quot;/nix/store/28jsah7962429qd6gds6w7fv7ii5g37p-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/arch.py&quot;, line 37, in &lt;module&gt;
    from .util import read_file
  File &quot;/nix/store/28jsah7962429qd6gds6w7fv7ii5g37p-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/util.py&quot;, line 25, in &lt;module&gt;
    gi.require_version(&quot;GIRepository&quot;, &quot;2.0&quot;)
  File &quot;/nix/store/5vym39px7vxysrrphl2an1h9dv0hp7ph-python3.12-pygobject-3.54.3/lib/python3.12/site-packages/gi/__init__.py&quot;, line 135, in require_version
    raise ValueError(f&quot;Namespace {namespace} not available for version {version}&quot;)
ValueError: Namespace GIRepository not available for version 2.0</pre>

python312Packages.mmengine
<pre>  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, markupsafe._speedups, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, regex._regex, PIL._imaging, lmdb.cpython, kiwisolver._cext, google._upb._message, psutil._psutil_linux (total: 34)
/nix/store/3c17amb5ssq1zcpb0lmkr8n2h50i2km9-pytest-check-hook/nix-support/setup-hook: line 23:   674 Segmentation fault         (core dumped) /nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.blivet
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/pbhj1k0f7qp89fbxcxq9i5nbyw6iwgj5-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import arch
  File &quot;/nix/store/pbhj1k0f7qp89fbxcxq9i5nbyw6iwgj5-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/arch.py&quot;, line 37, in &lt;module&gt;
    from .util import read_file
  File &quot;/nix/store/pbhj1k0f7qp89fbxcxq9i5nbyw6iwgj5-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/util.py&quot;, line 25, in &lt;module&gt;
    gi.require_version(&quot;GIRepository&quot;, &quot;2.0&quot;)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/6p1zq8x1ag4ha1b4jw08m8q6w9cjf3q9-python3.13-pygobject-3.54.3/lib/python3.13/site-packages/gi/__init__.py&quot;, line 135, in require_version
    raise ValueError(f&quot;Namespace {namespace} not available for version {version}&quot;)
ValueError: Namespace GIRepository not available for version 2.0</pre>

python313Packages.mmengine
<pre>  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: yaml._yaml, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, markupsafe._speedups, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, regex._regex, PIL._imaging, lmdb.cpython, kiwisolver._cext, google._upb._message, psutil._psutil_linux (total: 34)
/nix/store/ab4v2qp7q426zrizz38d4jfx025xifdf-pytest-check-hook/nix-support/setup-hook: line 23:   672 Segmentation fault         (core dumped) /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
