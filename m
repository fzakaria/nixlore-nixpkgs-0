From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ueberzugpp-2.9.6
Date: Mon, 24 Nov 2025 20:26:39 +0000
Message-ID: <464681.c3572591944@nixpkgs.nixlore.dev>
In-Reply-To: <464681@nixpkgs.nixlore.dev>
References: <464681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464681#issuecomment-3572591944
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the Hydra link would be relevant, as the failure you're having is

```
CMake Error at /nix/store/7va01f1pa6bkxy2a869dx148ajxx16dd-cmake-3.31.6/share/cmake-3.31/Modules/FindCUDAToolkit.cmake:896 (message):
  Could not find nvcc, please set CUDAToolkit_ROOT.
```

In other words, a CUDA-related issue. Probably @NixOS/cuda-maintainers will be able to help you?
