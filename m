From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Thu, 26 Nov 2026 14:33:49 +0000
Message-ID: <584256.c7194999399@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-7194999399
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python313*`
Commit: `99eb118465ae72d777dea0021d0b5701843d84b2`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- local-ai
- mistral-inference
- opensplatWithCuda
- tebreak

  :x: 6 packages failed to build:

- crewai
- music-assistant
- obliteratus
- vllm
- whisper-ctranslate2
- whisperx

  :white_check_mark: 52 packages built:

- aclpubcheck
- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- backgroundremover
- calibre
- cgt-calc
- comfyui
- contact
- convertx
- docling
- docling-serve
- easyocr
- frigate
- headroom
- heretic
- hindsight-api-slim
- hns
- immich-ml
- kirocrew
- lacus
- libretranslate
- maia3
- markitdown
- markitdown-mcp
- meshtastic
- mokuro
- newelle
- open-webui
- openai-whisper
- opensplat (opensplatWithRocm)
- optiland
- owocr
- pandera
- paperless-ngx
- piper-tts
- pocket-tts
- rembg
- rlama
- rocmPackages.aotriton
- smbcrawler
- tabbyapi
- tests.home-assistant-components.tami4
- tocpdf
- ultralytics
- unbook
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- wyoming-faster-whisper
- wyoming-piper

opensplat confirmed fix

https://github.com/NixOS/nixpkgs/pull/591782 - crewai broken without update

Not `aotriton` dependency based failures:
https://hydra.nixos.org/build/355489069 - music-assistant
https://hydra.nixos.org/build/354578792 - obliteratus broken on master
https://hydra.nixos.org/build/354861495 - vllm broken on master
https://hydra.nixos.org/build/355654604 - whisper-ctranslate2
https://hydra.nixos.org/build/355489421 - whisperx

Sorry for the noise on this one.
