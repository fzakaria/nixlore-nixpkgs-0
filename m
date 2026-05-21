From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: 44.0.1 -> 45.0.0
Date: Thu, 21 May 2026 20:06:45 +0000
Message-ID: <522774.c4512347891@nixpkgs.nixlore.dev>
In-Reply-To: <522774@nixpkgs.nixlore.dev>
References: <522774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522774#issuecomment-4512347891
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522774`
Commit: `4f993ac2067be5f66dc7750d1b9c386933149cf1`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python313Packages.wasmtime
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.wasmtime

  :white_check_mark: 1 package built:

- wasmtime

---

python313Packages.wasmtime
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/p7whampca8xmijv3bmqc75baisk9yg0a-python3.13-wasmtime-44.0.0/lib/python3.13/site-packages/wasmtime/__init__.py&quot;, line 17, in &lt;module&gt;
    from ._error import WasmtimeError, ExitTrap
  File &quot;/nix/store/p7whampca8xmijv3bmqc75baisk9yg0a-python3.13-wasmtime-44.0.0/lib/python3.13/site-packages/wasmtime/_error.py&quot;, line 2, in &lt;module&gt;
    from . import _ffi as ffi
  File &quot;/nix/store/p7whampca8xmijv3bmqc75baisk9yg0a-python3.13-wasmtime-44.0.0/lib/python3.13/site-packages/wasmtime/_ffi.py&quot;, line 152, in &lt;module&gt;
    from ._bindings import *  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/p7whampca8xmijv3bmqc75baisk9yg0a-python3.13-wasmtime-44.0.0/lib/python3.13/site-packages/wasmtime/_bindings.py&quot;, line 3142, in &lt;module&gt;
    _wasmtime_exn_delete = dll.wasmtime_exn_delete
                           ^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/ctypes/__init__.py&quot;, line 414, in __getattr__
    func = self.__getitem__(name)
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/ctypes/__init__.py&quot;, line 419, in __getitem__
    func = self._FuncPtr((name_or_ordinal, self))
AttributeError: /nix/store/p7whampca8xmijv3bmqc75baisk9yg0a-python3.13-wasmtime-44.0.0/lib/python3.13/site-packages/wasmtime/linux-x86_64/_libwasmtime.so: undefined symbol: wasmtime_exn_delete. Did you mean: &#x27;wasmtime_extern_delete&#x27;?</pre>

python314Packages.wasmtime
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/hp3vpq4dd30blmiqr812phab99ri00zr-python3.14-wasmtime-44.0.0/lib/python3.14/site-packages/wasmtime/__init__.py&quot;, line 17, in &lt;module&gt;
    from ._error import WasmtimeError, ExitTrap
  File &quot;/nix/store/hp3vpq4dd30blmiqr812phab99ri00zr-python3.14-wasmtime-44.0.0/lib/python3.14/site-packages/wasmtime/_error.py&quot;, line 2, in &lt;module&gt;
    from . import _ffi as ffi
  File &quot;/nix/store/hp3vpq4dd30blmiqr812phab99ri00zr-python3.14-wasmtime-44.0.0/lib/python3.14/site-packages/wasmtime/_ffi.py&quot;, line 152, in &lt;module&gt;
    from ._bindings import *  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hp3vpq4dd30blmiqr812phab99ri00zr-python3.14-wasmtime-44.0.0/lib/python3.14/site-packages/wasmtime/_bindings.py&quot;, line 3142, in &lt;module&gt;
    _wasmtime_exn_delete = dll.wasmtime_exn_delete
                           ^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/ctypes/__init__.py&quot;, line 486, in __getattr__
    func = self.__getitem__(name)
  File &quot;/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/ctypes/__init__.py&quot;, line 491, in __getitem__
    func = self._FuncPtr((name_or_ordinal, self))
AttributeError: /nix/store/hp3vpq4dd30blmiqr812phab99ri00zr-python3.14-wasmtime-44.0.0/lib/python3.14/site-packages/wasmtime/linux-x86_64/_libwasmtime.so: undefined symbol: wasmtime_exn_delete. Did you mean: &#x27;wasmtime_extern_delete&#x27;?</pre>
