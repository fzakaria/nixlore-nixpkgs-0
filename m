From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.19.1 -> 1.20.0
Date: Wed, 03 Dec 2025 20:21:01 +0000
Message-ID: <467242.c3608684165@nixpkgs.nixlore.dev>
In-Reply-To: <467242@nixpkgs.nixlore.dev>
References: <467242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467242#issuecomment-3608684165
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467242 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `fd2d0de4fa164dbd6f8b68017436cfd445d7e5a7`

---
### `x86_64-linux`

  :fast_forward: 51 packages marked as broken and skipped:

- local-ai
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.oryx
- python313Packages.oryx.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist

  :x: 11 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)

  :white_check_mark: 206 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- calibre
- deface
- deface.dist
- exo
- exo.dist
- immich-machine-learning
- immich-machine-learning.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nixpkgs-manual
- onnx
- onnx.dist
- piper-tts
- piper-tts.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.clu
- python312Packages.clu.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.paddle2onnx
- python312Packages.paddle2onnx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- rocmPackages.migraphx
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- deface
- deface.dist
- local-ai

  :x: 10 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- open-webui
- open-webui.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 71 packages built:

- calibre
- immich-machine-learning
- immich-machine-learning.dist
- nixpkgs-manual
- onnx
- onnx.dist
- piper-tts
- piper-tts.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- unbook
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python312Packages.skrl
<pre>ERROR tests/agents/jax/test_ddqn.py
ERROR tests/agents/jax/test_dqn.py
ERROR tests/agents/jax/test_ppo.py
ERROR tests/agents/jax/test_rpo.py
ERROR tests/agents/jax/test_sac.py
ERROR tests/agents/jax/test_td3.py
ERROR tests/envs/wrappers/jax/test_brax_envs.py
ERROR tests/envs/wrappers/jax/test_gym_envs.py
ERROR tests/envs/wrappers/jax/test_gymnasium_envs.py
ERROR tests/envs/wrappers/jax/test_isaacgym_envs.py
ERROR tests/envs/wrappers/jax/test_isaaclab_envs.py
ERROR tests/envs/wrappers/jax/test_omniverse_isaacgym_envs.py
ERROR tests/envs/wrappers/jax/test_pettingzoo_envs.py
ERROR tests/envs/wrappers/torch/test_pettingzoo_envs.py
ERROR tests/test_jax_config.py
ERROR tests/utils/model_instantiators/jax/test_definition.py
ERROR tests/utils/model_instantiators/jax/test_models.py
ERROR tests/utils/spaces/jax/test_spaces.py
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 21 errors in 1.68s ==============================</pre>

python313Packages.skrl
<pre>ERROR tests/agents/jax/test_ddqn.py
ERROR tests/agents/jax/test_dqn.py
ERROR tests/agents/jax/test_ppo.py
ERROR tests/agents/jax/test_rpo.py
ERROR tests/agents/jax/test_sac.py
ERROR tests/agents/jax/test_td3.py
ERROR tests/envs/wrappers/jax/test_brax_envs.py
ERROR tests/envs/wrappers/jax/test_gym_envs.py
ERROR tests/envs/wrappers/jax/test_gymnasium_envs.py
ERROR tests/envs/wrappers/jax/test_isaacgym_envs.py
ERROR tests/envs/wrappers/jax/test_isaaclab_envs.py
ERROR tests/envs/wrappers/jax/test_omniverse_isaacgym_envs.py
ERROR tests/envs/wrappers/jax/test_pettingzoo_envs.py
ERROR tests/envs/wrappers/torch/test_pettingzoo_envs.py
ERROR tests/test_jax_config.py
ERROR tests/utils/model_instantiators/jax/test_definition.py
ERROR tests/utils/model_instantiators/jax/test_models.py
ERROR tests/utils/spaces/jax/test_spaces.py
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 21 errors in 1.43s ==============================</pre>

rocmPackages.mivisionx
<pre>-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/iayix7sf8n2mcjihl16xxpppv6j2syjm-clr-6.4.3/bin/hipcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test HIP_CLANG_SUPPORTS_PARALLEL_JOBS
-- Performing Test HIP_CLANG_SUPPORTS_PARALLEL_JOBS - Success
-- AMD OpenVX -- Using HIP -- Path:/nix/store/iayix7sf8n2mcjihl16xxpppv6j2syjm-clr-6.4.3	Version:6.4.43484	Compiler:clang
-- AMD OpenVX -- OpenVX built with HIP Support
-- AMD OpenVX -- CMAKE_CXX_FLAGS: -O3 -DNDEBUG -fPIC -msse4.2 -std=gnu++14
-- AMD OpenVX -- OpenVX module added
CMake Error at /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDAToolkit.cmake:890 (message):
  Could not find nvcc, please set CUDAToolkit_ROOT.
Call Stack (most recent call first):
  /nix/store/8ygmrgaxz5sdahysxsl6jp4akbnzihmj-opencv-4.12.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/8ygmrgaxz5sdahysxsl6jp4akbnzihmj-opencv-4.12.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  amd_openvx_extensions/CMakeLists.txt:28 (find_package)

-- Configuring incomplete, errors occurred!</pre>
