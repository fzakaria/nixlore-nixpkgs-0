From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp-vulkan: 1.7.6 -> 1.8.0
Date: Thu, 09 Oct 2025 05:12:40 +0000
Message-ID: <447585.c3384163327@nixpkgs.nixlore.dev>
In-Reply-To: <447585@nixpkgs.nixlore.dev>
References: <447585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447585#issuecomment-3384163327
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-447585/results]$ ./whisper-cpp-vulkan-x86_64-linux/bin/whisper-cli -m ~/.local/share/whipper/ggml-large-v2.bin -f <snip>.wav  
ggml_vulkan: Found 1 Vulkan devices:
ggml_vulkan: 0 = Intel(R) Iris(R) Xe Graphics (RPL-P) (Intel open-source Mesa driver) | uma: 1 | fp16: 1 | bf16: 0 | warp size: 32 | shared memory: 65536 | int dot: 1 | matrix cores: none
load_backend: loaded Vulkan backend from /nix/store/ybv5ngzypd0h3fzmvfz0xg6ij05gfq7k-whisper-cpp-1.8.0/bin/libggml-vulkan.so
load_backend: loaded CPU backend from /nix/store/ybv5ngzypd0h3fzmvfz0xg6ij05gfq7k-whisper-cpp-1.8.0/bin/libggml-cpu-alderlake.so
whisper_init_from_file_with_params_no_state: loading model from '/home/hugh/.local/share/whipper/ggml-large-v2.bin'
whisper_init_with_params_no_state: use gpu    = 1
```
