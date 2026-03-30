From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch-lightning: 2.6.1 -> 2.6.2
Date: Mon, 30 Mar 2026 22:03:07 +0000
Message-ID: <504721.c4158447725@nixpkgs.nixlore.dev>
In-Reply-To: <504721@nixpkgs.nixlore.dev>
References: <504721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504721#issuecomment-4158447725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504721`
Commit: `9e216330ccd5e724b33931fa6fa00fb547b683ba`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 51 packages built:

- calibre
- convertx
- piper-tts
- piper-tts.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.onnx-asr
- python313Packages.onnx-asr.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.fastmri
- python314Packages.fastmri.dist
- python314Packages.finetuning-scheduler
- python314Packages.finetuning-scheduler.dist
- python314Packages.lightning
- python314Packages.lightning.dist
- python314Packages.onnx-asr
- python314Packages.onnx-asr.dist
- python314Packages.pytorch-lightning
- python314Packages.pytorch-lightning.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torch-pitch-shift
- python314Packages.torch-pitch-shift.dist
- python314Packages.torchaudio
- python314Packages.torchaudio.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- tts
- tts.dist
- unbook
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/kernels/portable/cpu/op_sub.cpp:57:3: note: in expansion of macro ‘ET_SWITCH_REAL_TYPES’
   57 |   ET_SWITCH_REAL_TYPES(compute_type, ctx, op_name, CTYPE_COMPUTE, [&amp;]() {
      |   ^~~~~~~~~~~~~~~~~~~~
make[3]: *** [CMakeFiles/util.dir/build.make:79: CMakeFiles/util.dir/extension/aten_util/aten_bridge.cpp.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:1074: CMakeFiles/util.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
/build/executorch/kernels/optimized/blas/BlasKernel.cpp: In function ‘float executorch::cpublas::internal::{anonymous}::reduce(at::vec::CPU_CAPABILITY::Vectorized&lt;float&gt;)’:
/build/executorch/kernels/optimized/blas/BlasKernel.cpp:74:7: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
   74 | float reduce(vec::Vectorized&lt;float&gt; x) {
      |       ^~~~~~
[ 98%] Linking CXX static library libcpublas.a
[ 98%] Built target cpublas
[ 98%] Linking CXX static library liboptimized_portable_kernels.a
[ 98%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/icvzm2c26fawcwhqi1krpk2vcknkjm16-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
