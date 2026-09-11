From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchcodec: use ffmpeg-headless
Date: Fri, 11 Sep 2026 08:07:12 +0000
Message-ID: <561750.c5631398062@nixpkgs.nixlore.dev>
In-Reply-To: <561750@nixpkgs.nixlore.dev>
References: <561750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561750#issuecomment-5631398062
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561750`
Commit: `d5afa32f03c6a2225d90383f3ca10e0df235e656`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.torchrl

  :white_check_mark: 52 packages built:

- aider-chat-full
- aider-chat-with-help
- comfyui
- music-assistant
- open-webui
- paperless-ngx
- python313Packages.beat-this
- python313Packages.daft
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.kserve
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcodec
- python313Packages.torchcrepe
- python313Packages.txtai
- python313Packages.vllm
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.daft
- python314Packages.encodec
- python314Packages.executorch
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcodec
- python314Packages.torchcrepe
- python314Packages.txtai
- python314Packages.whisperx
- vectorcode
- vimPlugins.vectorcode-nvim
- vllm
- whisper-ctranslate2
- whisperx

---
### `aarch64-linux`

  :white_check_mark: 45 packages built:

- aider-chat-full
- aider-chat-with-help
- comfyui
- music-assistant
- open-webui
- paperless-ngx
- python313Packages.beat-this
- python313Packages.daft
- python313Packages.encodec
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcodec
- python313Packages.torchcrepe
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.daft
- python314Packages.encodec
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcodec
- python314Packages.torchcrepe
- python314Packages.txtai
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 42 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- python313Packages.beat-this
- python313Packages.encodec
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcodec
- python313Packages.torchcrepe
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.encodec
- python314Packages.langchain-huggingface
- python314Packages.lerobot
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcodec
- python314Packages.torchcrepe
- python314Packages.whisperx
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisperx

---

python313Packages.torchrl
<pre>SKIPPED [1] test/envs/test_special.py:1774: MPS device not available
SKIPPED [1] test/envs/test_special.py:1788: MPS device not available
SKIPPED [1] test/test_distributed.py:777: skipping as only sync is supported
SKIPPED [1] test/test_inference_server.py:4637: needs CUDA
SKIPPED [2] test/test_inference_server.py:4709: needs CUDA
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_specs_and_rollout - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_snapshot_indexing_extra_state_writeback - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_sparse_coordinate_reward - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_construction_time_positions - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_reset_position_overrides - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_macro_helper_api - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_partial_orientation_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_cartesian_waypoint_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
FAILED test/libs/test_mujoco.py::TestMujoco::test_microduck_example_recurrent_ppo_trains_on_whole_episodes - ModuleNotFoundError: No module named &#x27;hydra&#x27;
FAILED test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding[observation-tokens] - OSError: We couldn&#x27;t connect to &#x27;https://huggingface.co&#x27; to load the files,...
FAILED test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding[in_key1-out_key1] - OSError: We couldn&#x27;t connect to &#x27;https://huggingface.co&#x27; to load the files,...
FAILED test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_without_attention_mask - OSError: We couldn&#x27;t connect to &#x27;https://huggingface.co&#x27; to load the files,...
= 4 failed, 24372 passed, 3636 skipped, 10 xfailed, 43520 warnings, 12 rerun in 795.06s (0:13:15) =</pre>
