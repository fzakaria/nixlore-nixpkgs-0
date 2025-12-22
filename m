From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{gradio: 5.49.1 -> 6.1.0,gradio-client: 1.12.1 -> 2.0.1,gradio-pdf: 0.0.22 -> 0.0.23}
Date: Mon, 22 Dec 2025 03:19:20 +0000
Message-ID: <446537.c3680219838@nixpkgs.nixlore.dev>
In-Reply-To: <446537@nixpkgs.nixlore.dev>
References: <446537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446537#issuecomment-3680219838
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446537`
Commit: `9c931abdf4a53bdd22b1eab3f30176f9be6c6a5e`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 23 packages built:

- nixpkgs-manual
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 23 packages built:

- nixpkgs-manual
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- rembg
- rembg.dist

  :white_check_mark: 17 packages built:

- nixpkgs-manual
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- rembg
- rembg.dist

  :white_check_mark: 17 packages built:

- nixpkgs-manual
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

---

Error logs: `x86_64-darwin`

rembg
<pre>  File &quot;{{storeDir}}/lib/python3.13/site-packages/pymatting/__init__.py&quot;, line 2, in &lt;module&gt;
    from pymatting.util import *
  File &quot;{{storeDir}}/lib/python3.13/site-packages/pymatting/util/__init__.py&quot;, line 2, in &lt;module&gt;
    from pymatting.util.kdtree import KDTree, knn
  File &quot;{{storeDir}}/lib/python3.13/site-packages/pymatting/util/kdtree.py&quot;, line 7, in &lt;module&gt;
    @njit(&quot;i8(i8[:], i8[:], i8[:], i8[:], i8[:], f4[:, :, :], f4[:], f4[:, :], i8[:], i8)&quot;, cache=True, nogil=True)
     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/decorators.py&quot;, line 227, in wrapper
    disp.enable_caching()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/dispatcher.py&quot;, line 811, in enable_caching
    self._cache = FunctionCache(self.py_func)
                  ~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/caching.py&quot;, line 687, in __init__
    self._impl = self._impl_class(py_func)
                 ~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/numba/core/caching.py&quot;, line 423, in __init__
    raise RuntimeError(&quot;cannot cache function %r: no locator available &quot;
                       &quot;for file %r&quot; % (qualname, source_path))
RuntimeError: cannot cache function &#x27;_make_tree&#x27;: no locator available for file &#x27;{{storeDir}}/lib/python3.13/site-packages/pymatting/util/kdtree.py&#x27;</pre>

---

Error logs: `aarch64-darwin`

rembg
<pre>Successfully built rembg-2.0.69-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rembg-2.0.69-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed rembg-2.0.69-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-18360-1953194031/ in /nix/store/sal00i934kql9qaipi9ps341sprf1f23-python3.13-rembg-2.0.69...
patching script interpreter paths in /nix/store/sal00i934kql9qaipi9ps341sprf1f23-python3.13-rembg-2.0.69
stripping (with command strip and flags -S) in  /nix/store/sal00i934kql9qaipi9ps341sprf1f23-python3.13-rembg-2.0.69/lib /nix/store/sal00i934kql9qaipi9ps341sprf1f23-python3.13-rembg-2.0.69/bin
checking for references to /nix/var/nix/builds/nix-18360-1953194031/ in /nix/store/h9z143z7vhqnnmys1p256pnlkr02cv4n-python3.13-rembg-2.0.69-dist...
patching</pre>
