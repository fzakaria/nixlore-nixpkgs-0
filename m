From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: 2.8.2 -> 2.8.3
Date: Wed, 27 May 2026 16:15:54 +0000
Message-ID: <514440.c4556402079@nixpkgs.nixlore.dev>
In-Reply-To: <514440@nixpkgs.nixlore.dev>
References: <514440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514440#issuecomment-4556402079
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514440 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f4adbf877dafcaa81331881b039a83cb1528856f`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.exllamav2
- python313Packages.exllamav3
- python314Packages.exllamav2
- python314Packages.exllamav3
- tabbyapi

  :white_check_mark: 2 packages built:

- python313Packages.flash-attn
- python314Packages.flash-attn

---

python313Packages.exllamav2
<pre>    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 716, in build_extensions
    _check_cuda_version(compiler_name, compiler_version)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/291svvk6bn3mfw0k57lp8d2plhdb1k46-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 574, in _check_cuda_version
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: The current installed version of g++ (15.2.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (&gt;=6.0.0, &lt;15.0).

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.exllamav2
<pre>    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/s6vc71rgcng3f193ymddccj140p7xy7v-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 716, in build_extensions
    _check_cuda_version(compiler_name, compiler_version)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s6vc71rgcng3f193ymddccj140p7xy7v-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 574, in _check_cuda_version
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: The current installed version of g++ (15.2.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (&gt;=6.0.0, &lt;15.0).

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
