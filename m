From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.torch: build failed
Date: Thu, 14 May 2026 06:33:43 +0000
Message-ID: <520019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520019
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

build fails

### Steps to reproduce

try to rebuild on stable nixpkgs

### Expected behaviour

working

### Screenshots

_No response_

### Relevant log output

```console
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/84qz2fglv81652421vid31wkvawxddvs-python3.12-torch-2.9.1
┃          /nix/store/9f8bi5jb2j8hybapbj98x066fpjkil3c-python3.12-torch-2.9.1-lib
┃          /nix/store/gk0gl09rn3pf8ypr46q4gq8hl3zrkfv9-python3.12-torch-2.9.1-dist
┃          /nix/store/gk0h7msvj1yw0sm4ya9bxim664jr55xb-python3.12-torch-2.9.1-cxxdev
┃          /nix/store/xvsv4aaw0jiyih8lhmy196w44wm7spnj-python3.12-torch-2.9.1-dev
┃        Last 25 log lines:
┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 72136; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 83423; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 83536; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 85863; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 85976; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 88478; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 88591; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 90902; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 91015; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 93676; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 93789; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 98798; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > ptxas /build/tmpxft_00005924_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 98911; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' …┃        > [4034/7697] Building CUDA object caffe2/aten/src/ATen/CMakeFiles/flash_attention.dir/__/__/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu.o
┃        > FAILED: [code=9] caffe2/aten/src/ATen/CMakeFiles/flash_attention.dir/__/__/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_causal_sm80.cu.o
┃        > /nix/store/1f2kka3n146z90ic30jndx4297n2fl2d-cuda12.8-cuda_nvcc-12.8.93/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/c++ -DCUTE_SM90_EXTENDED_MMA_SHAPES_ENAB…┃        > nvcc error   : '"$CICC_PATH/cicc"' died due to signal 9 (Kill signal)
┃        > [4035/7697] Building CUDA object caffe2/aten/src/ATen/CMakeFiles/flash_attention.dir/__/__/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_sm80.cu.o
┃        > FAILED: [code=9] caffe2/aten/src/ATen/CMakeFiles/flash_attention.dir/__/__/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim256_fp16_sm80.cu.o
┃        > /nix/store/1f2kka3n146z90ic30jndx4297n2fl2d-cuda12.8-cuda_nvcc-12.8.93/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/c++ -DCUTE_SM90_EXTENDED_MMA_SHAPES_ENAB…┃        > nvcc error   : '"$CICC_PATH/cicc"' died due to signal 9 (Kill signal)
┃        > [4049/7697] Building CUDA object caffe2/aten/src/ATen/CMakeFiles/flash_attention.dir/__/__/__/third_party/flash-attention/csrc/flash_attn/src/flash_bwd_hdim64_fp16_sm80.cu.ocu.oK
┃        > ninja: build stopped: subcommand failed.
┃        >
┃        > ERROR Backend subprocess exited when trying to invoke build_wheel
┃        For full logs, run:
┃          nix log /nix/store/lwcribd48qwl6d8jfn68xw45jz4x0hbh-python3.12-torch-2.9.1.drv


rebuild tree looks like
┃    │  │     │           ┌─ ⏸ python3.12-safetensors-0.7.0 waiting for 1 ⏵
┃    │  │     │        ┌─ ⏸ python3.12-transformers-4.57.1
┃    │  │     │     ┌─ ⏸ python3.12-ctranslate2-4.6.1
┃    │  │     │  ┌─ ⏸ python3.12-faster-whisper-1.2.1
┃    │  │     │  ├─ ⏵ python3.12-torch-2.9.1 (buildPhase) ⏱ 12h18m31s (∅ 3h6m53s)
```

### Additional context

my system python setup
```
  environment.systemPackages = with pkgs; [
    ( python312.withPackages ( python-pkgs: with python-pkgs; [
      requests
      ffmpeg
      gdown
      nvidia-ml-py ## btop
      setuptools-rust
      faster-whisper
      torchWithCuda
      pyautogui
      whisper-ctranslate2
      aiohttp
      ]))
```

my overlay for torch
```
final: prev: {
  ctranslate2 = prev.ctranslate2.override {
    withCUDA = true;
    withCuDNN = true;
  };
}
```


full logs

[full.log](https://github.com/user-attachments/files/27747485/full.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.25, NixOS, 25.11 (Xantusia), 25.11.20260429.755f5aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/fm3z9r7r90yh8l7ai6cn6gsrp6h27ira-source`

### Notify maintainers

@GaetanLepage 
@LunNova 
@teh 
@thoughtpolice 
@tscholak 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520019
