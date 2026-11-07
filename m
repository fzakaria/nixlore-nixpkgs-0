From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Sat, 07 Nov 2026 11:05:02 +0000
Message-ID: <584256.c6705987252@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-6705987252
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python313*`

---
### `x86_64-linux`

  ⏩ 12 packages marked as broken and skipped:

- aider-chat-with-help
- aider-chat-full
- adscan
- hindsight-api-slim
- local-ai
- mistral-inference
- obliteratus
- opensplatWithCuda
- rembg
- tebreak
- vectorcode
- vimPlugins.vectorcode-nvim

  ❌ 5 packages failed to build:

- crewai
- opensplat (opensplatWithRocm)
- tabbyapi
- music-assistant
- vllm

  ✅ 41 packages built:

- backgroundremover
- aclpubcheck
- contact
- calibre
- convertx
- comfyui
- easyocr
- hns
- docling
- lacus
- immich-machine-learning
- maia3
- markitdown
- markitdown-mcp
- meshtastic
- alpaca
- mokuro
- docling-serve
- libretranslate
- openai-whisper
- frigate
- heretic
- optiland
- pandera
- piper-tts
- open-webui
- newelle
- rocmPackages.aotriton
- pocket-tts
- owocr
- ultralytics
- rlama
- unbook
- tocpdf
- unstructured-api
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper
- wyoming-piper
- tests.home-assistant-components.tami4
- paperless-ngx

Broken on master
- [vllm](https://hydra.nixos.org/job/nixpkgs/unstable/pkgsRocm.vllm.x86_64-linux)
- [opensplat](https://hydra.nixos.org/job/nixpkgs/unstable/pkgsRocm.opensplat.x86_64-linux)
- [crewai](https://hydra.nixos.org/job/nixpkgs/unstable/pkgsRocm.crewai.x86_64-linux)
