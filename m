From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bitsandbytes: 0.47.0 -> 0.48.1, support rocm
Date: Thu, 09 Oct 2025 13:33:40 +0000
Message-ID: <443210.c3385919788@nixpkgs.nixlore.dev>
In-Reply-To: <443210@nixpkgs.nixlore.dev>
References: <443210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443210#issuecomment-3385919788
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443210`
Commit: `480f7a5408df92d909aa6f8cd2fb76d982a14540`

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.unsloth
- python312Packages.unsloth.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.unsloth
- python313Packages.unsloth.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchao
- python313Packages.torchao.dist

  :white_check_mark: 14 packages built:

- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.unsloth
- python312Packages.unsloth.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.unsloth
- python313Packages.unsloth.dist

---

Error logs: `aarch64-linux`

python313Packages.mmengine
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mmengine
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest --deselect=tests/test_visualizer/test_vis_backend.py::TestAimVisBackend --deselect=tests/test_visualizer/test_vis_backend.py::TestDVCLiveVisBackend --deselect=tests/test_fileio/test_backends/test_petrel_backend.py::TestPetrelBackend -k not\ \(test_fileclient\)\ and\ not\ \(test_http_backend\)\ and\ not\ \(test_misc\)\ and\ not\ \(test_dump\)\ and\ not\ \(test_deepcopy\)\ and\ not\ \(test_copy\)\ and\ not\ \(test_lazy_import\)\ and\ not\ \(test_lazy_module\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
testpaths: tests
plugins: hypothesis-6.136.9, hydra-core-1.3.2, anyio-4.10.0, typeguard-4.4.4</pre>

python313Packages.torchao
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torchao
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
pythonImportsCheckPhase completed in 1 minutes 12 seconds
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_on_dummy_distilbert\)\ and\ not\ \(test_gptq_mt\)\ and\ not\ \(test_quantize_per_token_cpu\)\ and\ not\ \(test_smooth_linear_cpu\)\ and\ not\ \(test_int8_weight_only_quant_with_freeze_0_cpu\)\ and\ not\ \(test_int8_weight_only_quant_with_freeze_1_cpu\)\ and\ not\ \(test_int8_weight_only_quant_with_freeze_2_cpu\)\ and\ not\ \(test_save_load_int4woqtensors_2_cpu\)\ and\ not\ \(test_save_load_int8woqtensors_0_cpu\)\ and\ not\ \(test_save_load_int8woqtensors_1_cpu\) --numprocesses=4
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
plugins: hypothesis-6.136.9, xdist-3.8.0
4 workers [5118 items]
ssssssssssssssssssssssssssssssssssssssssssssssssssssss.sssssssssss.ss.ss [  1%]
s.sss.ss.s.sssssssssss.ssssssss.ssssssssssssssssssssssss........ssssssss [  2%]</pre>

---

My aarch64-linux machine is pretty weak & crashed
