From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasmtime: 45.0.2 -> 46.0.1, python3Packages.wasmtime: 45.0.0 -> 46.0.1
Date: Fri, 26 Jun 2026 10:55:44 +0000
Message-ID: <535388.c4808873295@nixpkgs.nixlore.dev>
In-Reply-To: <535388@nixpkgs.nixlore.dev>
References: <535388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535388#issuecomment-4808873295
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535388`
Commit: `75dd5d573a2d17871448a879ecfbdc5cf43c9b49`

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
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
collecting ...
collected 153 items / 1 error

==================================== ERRORS ====================================
_______________________ ERROR collecting ci/cbindgen.py ________________________
ci/cbindgen.py:317: in &lt;module&gt;
    raise RuntimeError(&quot;bindings need an update, run this script&quot;)
E   RuntimeError: bindings need an update, run this script
=========================== short test summary info ============================
ERROR ci/cbindgen.py - RuntimeError: bindings need an update, run this script
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.53s ===============================</pre>

python314Packages.wasmtime
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.4, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
collecting ...
collected 153 items / 1 error

==================================== ERRORS ====================================
_______________________ ERROR collecting ci/cbindgen.py ________________________
ci/cbindgen.py:317: in &lt;module&gt;
    raise RuntimeError(&quot;bindings need an update, run this script&quot;)
E   RuntimeError: bindings need an update, run this script
=========================== short test summary info ============================
ERROR ci/cbindgen.py - RuntimeError: bindings need an update, run this script
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.58s ===============================</pre>
