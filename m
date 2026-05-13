From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upscaler: Algorithm failed.
Date: Wed, 13 May 2026 21:08:38 +0000
Message-ID: <519917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519917
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I always get this error: Algorithm failed.

I tried PNG, JPEG and Webp images, Photo and Digital Art model, 2x and 4x.

### Steps to reproduce

1. try any upscaling

### Expected behaviour

no error

### Screenshots

_No response_

### Relevant log output

```console
Algorithm failed.
Result code: 0
Output: 🚀 Starting Upscayl - Copyright © 2024
✨ Detected scale x4
✨ Using the default scale x4
[2026-05-13 22:51:20.025] [MANGOHUD] [error] [overlay_params.cpp:151] Unrecognized key: 'none'
[2026-05-13 22:51:20.040] [MANGOHUD] [info] [gpu.cpp:89] Set renderD128 as active GPU (driver=nvidia id=10de:2786 pci_dev=0000:01:00.0)
[0 NVIDIA GeForce RTX 4070]  queueC=2[8]  queueG=0[16]  queueT=1[2]
[0 NVIDIA GeForce RTX 4070]  bugsbn1=0  bugbilz=0  bugcopc=0  bugihfa=0
[0 NVIDIA GeForce RTX 4070]  fp16-p/s/u/a=1/1/1/1  int8-p/s/u/a=1/1/1/1
[0 NVIDIA GeForce RTX 4070]  subgroup=32(32~32)  ops=1/1/1/1/1/1/1/1/1/1
[0 NVIDIA GeForce RTX 4070]  fp16-8x8x16/16x8x8/16x8x16/16x16x16=0/1/1/1
[1 llvmpipe (LLVM 21.1.7, 256 bits)]  queueC=0[1]  queueG=0[1]  queueT=0[1]
[1 llvmpipe (LLVM 21.1.7, 256 bits)]  bugsbn1=0  bugbilz=0  bugcopc=0  bugihfa=0
[1 llvmpipe (LLVM 21.1.7, 256 bits)]  fp16-p/s/u/a=1/1/1/1  int8-p/s/u/a=1/1/1/1
[1 llvmpipe (LLVM 21.1.7, 256 bits)]  subgroup=8(8~8)  ops=1/1/1/1/1/1/1/1/1/1
[1 llvmpipe (LLVM 21.1.7, 256 bits)]  fp16-8x8x16/16x8x8/16x8x16/16x16x16=0/0/0/0
0.00%
2.50%
5.00%
7.50%
10.00%
12.50%
15.00%
17.50%
20.00%
22.50%
25.00%
27.50%
30.00%
32.50%
35.00%
37.50%
40.00%
42.50%
45.00%
47.50%
50.00%
52.50%
55.00%
57.50%
60.00%
62.50%
65.00%
67.50%
70.00%
72.50%
75.00%
77.50%
80.00%
82.50%
85.00%
87.50%
90.00%
92.50%
95.00%
97.50%
🏞️ Resizing image according to output scale
🏞️ Scaled image from 1600x987 to 6400x3948
100.00%

🙌 Upscayled Successfully!
```

### Additional context

Nvidia 4070 GPU
Intel i9-9900K CPU
64 GB RAM

This also happens with the package from unstable.

`nix-shell -I nixpkgs=channel:nixos-unstable -p upscaler`

It looks like it is using upscayl internally. It's package works, but results are terrible.

I don't have this issue with the package from Flathub.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.10684.8fd9daa3db09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"agenix, home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/fxi8lviscg8j27y7km48y7n6x34m8xqi-nixos-25.11/nixos`


### Notify maintainers

    @LordGrimmauld @getchoo @Aleksanaa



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
GitHub: https://github.com/NixOS/nixpkgs/issues/519917
