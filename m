From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sun, 23 Nov 2025 11:31:46 +0000
Message-ID: <461605.c3567851151@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3567851151
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI
Changes after enable CUDA:
```
Version 125 -> 126:
  btop: +13.8 KiB
  ctranslate2: +48284.4 KiB
  cuda-merged: ∅ → 12.8, +1446.0 KiB
  cuda12.8-cuda_cuobjdump: ∅ → 12.8.90, +626.2 KiB
  cuda12.8-cuda_cupti: ∅ → 12.8.90, +62657.8 KiB
  cuda12.8-cuda_cuxxfilt: ∅ → 12.8.90, +85.7 KiB
  cuda12.8-cuda_gdb: ∅ → 12.8.90, +53916.8 KiB
  cuda12.8-cuda_nvcc: ∅ → 12.8.93, +313592.4 KiB
  cuda12.8-cuda_nvdisasm: ∅ → 12.8.90, +5831.2 KiB
  cuda12.8-cuda_nvml_dev: ∅ → 12.8.90, +1351.0 KiB
  cuda12.8-cuda_nvprune: ∅ → 12.8.90, +185.6 KiB
  cuda12.8-cuda_nvrtc: ∅ → 12.8.93, +217005.5 KiB
  cuda12.8-cuda_nvtx: ∅ → 12.8.90, +357.0 KiB
  cuda12.8-cuda_profiler_api: ∅ → 12.8.90, +12.3 KiB
  cuda12.8-cuda_sanitizer_api: ∅ → 12.8.93, +39650.9 KiB
  cuda12.8-cudnn: ∅ → 9.13.0.50, +945053.6 KiB
  cuda12.8-libcublas: +1208.3 KiB
  cuda12.8-libcufft: ∅ → 11.3.3.83, +273223.9 KiB
  cuda12.8-libcufile: ∅ → 1.13.1.3, +3229.6 KiB
  cuda12.8-libcurand: ∅ → 10.3.9.90, +135637.1 KiB
  cuda12.8-libcusolver: ∅ → 11.7.3.90, +393907.1 KiB
  cuda12.8-libcusparse: ∅ → 12.5.8.93, +378118.4 KiB
  cuda12.8-libcusparse_lt: ∅ → 0.8.1.1, +333046.2 KiB
  cuda12.8-libnpp: ∅ → 12.3.3.100, +322798.6 KiB
  cuda12.8-libnvjitlink: ∅ → 12.8.93, +91915.6 KiB
  cuda12.8-nccl: ∅ → 2.28.7-1, +332191.7 KiB
  nixos-manual: +24.3 KiB
  nixos-system-i9: 25.11.20251122.050e09e → 25.11.20251123.c661dc4
  ollama: -55021.6 KiB
  onnxruntime: +1643321.7 KiB
  opencv: +1885095.2 KiB
  python3.13-chromadb: 1.2.2 → 1.3.5, +634.3 KiB
  python3.13-onnxruntime: +1671548.1 KiB
  python3.13-tensorflow: 2.20.0 → ∅, -1292825.7 KiB
  python3.13-tensorflow-gpu: ∅ → 2.20.0, +2035417.1 KiB
  python3.13-torch: +1972021.1 KiB
  rdma-core: ∅ → 60.0, +4141.2 KiB
  setup-cuda: ∅ → ε
  source: +8.3 KiB
  vte: -18.2 KiB
  whisper-cpp: +241671.9 KiB
```
