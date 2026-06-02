From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Tue, 02 Jun 2026 20:19:27 +0000
Message-ID: <519925.c4606682362@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#issuecomment-4606682362
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519925 --extra-nixpkgs-config '{ rocmSupport = true; }' --package python313Packages.torch --package python314Packages.torchvision --package python3Packages.torchcodec --package python313Packages.torchaudio --package python313Packages.torchvision --package python314Packages.torch --package python314Packages.torchcodec --package python314Packages.torchaudio`
Commit: `fbc176127d73c02fa5a69864961fc03745ba9ba8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.torchaudio
- python314Packages.torchaudio
- python314Packages.torchcodec
- python3Packages.torchcodec

  :white_check_mark: 4 packages built:

- python313Packages.torch
- python313Packages.torchvision
- python314Packages.torch
- python314Packages.torchvision

---

python314Packages.torchcodec
<pre>  File &quot;&lt;string&gt;&quot;, line 68, in run
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 484, in build_extensions
    self._build_extensions_serial()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 510, in _build_extensions_serial
    self.build_extension(ext)
    ~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;string&gt;&quot;, line 107, in build_extension
  File &quot;&lt;string&gt;&quot;, line 138, in _build_all_extensions_with_cmake
  File &quot;/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;/build/source&#x27;, &#x27;-DCMAKE_INSTALL_PREFIX=/build/source/build/lib.linux-x86_64-cpython-314/torchcodec&#x27;, &#x27;-DTorch_DIR=/nix/store/myncis8dzcznzscbjn24w7mprgpkg4c6-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/share/cmake/Torch&#x27;, &#x27;-DCMAKE_VERBOSE_MAKEFILE=ON&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DPYTHON_VERSION=3.14&#x27;, &#x27;-DENABLE_CUDA=&#x27;, &#x27;-DTORCHCODEC_DISABLE_COMPILE_WARNING_AS_ERROR=OFF&#x27;, &#x27;-DTORCHCODEC_DISABLE_HOMEBREW_RPATH=OFF&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python3Packages.torchcodec
<pre>  File &quot;&lt;string&gt;&quot;, line 68, in run
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 484, in build_extensions
    self._build_extensions_serial()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 510, in _build_extensions_serial
    self.build_extension(ext)
    ~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;string&gt;&quot;, line 107, in build_extension
  File &quot;&lt;string&gt;&quot;, line 138, in _build_all_extensions_with_cmake
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;/build/source&#x27;, &#x27;-DCMAKE_INSTALL_PREFIX=/build/source/build/lib.linux-x86_64-cpython-313/torchcodec&#x27;, &#x27;-DTorch_DIR=/nix/store/78sh65lsnyy5yp36qv97gvj1i5rci58v-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/share/cmake/Torch&#x27;, &#x27;-DCMAKE_VERBOSE_MAKEFILE=ON&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DPYTHON_VERSION=3.13&#x27;, &#x27;-DENABLE_CUDA=&#x27;, &#x27;-DTORCHCODEC_DISABLE_COMPILE_WARNING_AS_ERROR=OFF&#x27;, &#x27;-DTORCHCODEC_DISABLE_HOMEBREW_RPATH=OFF&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
