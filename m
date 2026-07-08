From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.torchaudio: relax some platform specific ignored tests
Date: Wed, 08 Jul 2026 16:38:06 +0000
Message-ID: <539642.c4917047872@nixpkgs.nixlore.dev>
In-Reply-To: <539642@nixpkgs.nixlore.dev>
References: <539642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539642#issuecomment-4917047872
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539642`
Commit: [`a3e227e923a5970a54841e6107e620ed6cd89778`](https://github.com/NixOS/nixpkgs/commit/a3e227e923a5970a54841e6107e620ed6cd89778) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3e227e923a5970a54841e6107e620ed6cd89778..pull/539642/head))
Merge: [`28ad0017cd2742b60027abe9a5143cd5d929120d`](https://github.com/NixOS/nixpkgs/commit/28ad0017cd2742b60027abe9a5143cd5d929120d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28955231063/attempts/1

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 32 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- open-webui
- python313Packages.beat-this
- python313Packages.crawl4ai
- python313Packages.daft
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.langchain-huggingface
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
- python313Packages.torchcrepe
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.crawl4ai
- python314Packages.daft
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- python314Packages.txtai
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 12 packages built:

- music-assistant
- python314Packages.beat-this
- python314Packages.encodec
- python314Packages.pyannote-audio
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- whisperx (python314Packages.whisperx)
- whisper-ctranslate2

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 41 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- music-assistant
- open-webui
- python313Packages.beat-this
- python313Packages.crawl4ai
- python313Packages.daft
- python313Packages.encodec
- python313Packages.langchain-huggingface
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
- python313Packages.torchcrepe
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.crawl4ai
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
- python314Packages.torchcrepe
- python314Packages.txtai
- whisperx (python314Packages.whisperx)
- whisper-ctranslate2

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.torchcrepe
- python314Packages.pyannote-audio
- whisperx (python314Packages.whisperx)
- whisper-ctranslate2

  :white_check_mark: 17 packages built:

- python313Packages.beat-this
- python313Packages.encodec
- python313Packages.pyannote-audio
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.encodec
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
