From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nvtx: 3.6.0 -> 3.7.0
Date: Sat, 07 Nov 2026 01:40:27 +0000
Message-ID: <584138.r5809259023@nixpkgs.nixlore.dev>
In-Reply-To: <584138@nixpkgs.nixlore.dev>
References: <584138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584138#pullrequestreview-5809259023
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

from an internal build farm: ship it!

```
nixpkgs-review (cudaCapabilities = [ "8.9" ]) on df8cfcdecc0f

x86_64-linux
✅ built (18):
cudaPackages.cudatoolkit
cudaPackages.cuvs
cudaPackages.dali
cudaPackages.libnvshmem
cudaPackages.nvimgcodec
cudaPackages.nvtx
cudaPackages.raft
cudaPackages.rmm
python313Packages.cupy
python313Packages.nvtx
python313Packages.tensorflowWithCuda
python313Packages.torchaudio-bin
python313Packages.torchvision-bin
python314Packages.cupy
python314Packages.nvidia-dali
python314Packages.nvtx
python314Packages.torchaudio-bin
python314Packages.torchvision-bin
❌ failed (5):
cudaPackages.cuda-samples          (also fails on master: thrust::make_tuple)
python313Packages.nvidia-dali      (also fails on master: No module named 'clang')
python313Packages.torchWithCuda    (builder OOM, not this PR)
python314Packages.torchWithCuda    (builder OOM, not this PR)
opensplatWithCuda                  (depends on torchWithCuda)

aarch64-linux
✅ built (17):
cudaPackages.cudatoolkit
cudaPackages.cuvs
cudaPackages.dali
cudaPackages.libnvshmem
cudaPackages.nvimgcodec
cudaPackages.nvtx
cudaPackages.raft
cudaPackages.rmm
python313Packages.cupy
python313Packages.nvtx
python313Packages.torchaudio-bin
python313Packages.torchvision-bin
python314Packages.cupy
python314Packages.nvidia-dali
python314Packages.nvtx
python314Packages.torchaudio-bin
python314Packages.torchvision-bin
❌ failed (5):
cudaPackages.cuda-samples          (also fails on master)
python313Packages.nvidia-dali      (also fails on master)
python313Packages.torchWithCuda    (builder OOM, not this PR)
python314Packages.torchWithCuda    (builder OOM, not this PR)
opensplatWithCuda                  (depends on torchWithCuda)
```

Reviewed-by: ethancedwards8 <ethancedwards8@users.noreply.github.com>
