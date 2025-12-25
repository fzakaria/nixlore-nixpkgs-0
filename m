From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Thu, 25 Dec 2025 15:39:10 +0000
Message-ID: <469378.c3691549919@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3691549919
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix run .#pkgsRocm.llama-cpp -- -hf ggml-org/functiongemma-270m-it-GGUF -c 0 -fa 1 -p "hello" -ub 1 -b 1
ggml_cuda_init: GGML_CUDA_FORCE_MMQ:    no
ggml_cuda_init: GGML_CUDA_FORCE_CUBLAS: no
ggml_cuda_init: found 1 ROCm devices:
  Device 0: AMD Ryzen 9 7950X 16-Core Processor, gfx1036 (0x1036), VMM: no, Wave Size: 32
common_download_file_single_online: using cached file: ~/.cache/llama.cpp/ggml-org_functiongemma-270m-it-GGUF_functiongemma-270m-it-bf16.gguf

Loading model...  


▄▄ ▄▄
██ ██
██ ██  ▀▀█▄ ███▄███▄  ▀▀█▄    ▄████ ████▄ ████▄
██ ██ ▄█▀██ ██ ██ ██ ▄█▀██    ██    ██ ██ ██ ██
██ ██ ▀█▄██ ██ ██ ██ ▀█▄██ ██ ▀████ ████▀ ████▀
                                    ██    ██
                                    ▀▀    ▀▀

build      : b7445-4b2a477
model      : ggml-org/functiongemma-270m-it-GGUF
modalities : text

available commands:
  /exit or Ctrl+C     stop or exit
  /regen              regenerate the last response
  /clear              clear the chat history
  /read               add a text file


> hello

Hello! How can I help you today?

[ Prompt: 55.4 t/s | Generation: 20.1 t/s ]
```
