From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-modules: use clr.localGpuTargets everywhere
Date: Sun, 25 Jan 2026 18:52:16 +0000
Message-ID: <482549.c3797083407@nixpkgs.nixlore.dev>
In-Reply-To: <482549@nixpkgs.nixlore.dev>
References: <482549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482549#issuecomment-3797083407
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482549 --package rocmPackages.gfx908.rocwmma --package rocmPackages.gfx1030.mivisionx --package rocmPackages.gfx1150.mivisionx --package rocmPackages.gfx1030.hipsparse --package rocmPackages.gfx90a.rocalution --package rocmPackages.gfx1100.rpp --package rocmPackages.gfx942.rocprim --package rocmPackages.gfx1030.hipblas --package rocmPackages.gfx1100.hiprand --package rocmPackages.gfx1150.hipcub --package rocmPackages.gfx908.mivisionx --package rocmPackages.gfx1100.hipsparse --package rocmPackages.gfx90a.hipsparse --package rocmPackages.gfx908.hipcub --package rocmPackages.gfx1030.rocprim --package rocmPackages.gfx942.miopen --package rocmPackages.gfx908.rocthrust --package rocmPackages.gfx908.rocalution --package rocmPackages.gfx908.hipsolver --package rocmPackages.gfx1150.rocprim --package rocmPackages.gfx1030.rocalution --package rocmPackages.gfx90a.hipcub --package rocmPackages.gfx942.hipsparse --package rocmPackages.gfx1150.hiprand --package rocmPackages.gfx90a.rocprim --package rocmPackages.gfx1030.hipfft --package rocmPackages.gfx908.hipblas --package rocmPackages.gfx1150.rocwmma --package rocmPackages.gfx1150.hipsolver --package rocmPackages.gfx1100.rocalution --package rocmPackages.gfx942.rpp --package rocmPackages.gfx90a.hiprand --package rocmPackages.gfx90a.hipblas --package rocmPackages.gfx942.hiprand --package rocmPackages.gfx1030.rpp --package rocmPackages.gfx1100.hipsolver --package rocmPackages.gfx1150.miopen --package rocmPackages.gfx1100.rocprim --package rocmPackages.gfx90a.rpp --package rocmPackages.gfx942.rocwmma --package rocmPackages.gfx1100.hipblas --package rocmPackages.gfx1100.rocthrust --package rocmPackages.gfx90a.miopen --package rocmPackages.gfx908.hipfft --package rocmPackages.gfx1100.hipfft --package rocmPackages.gfx942.mivisionx --package rocmPackages.gfx90a.rocthrust --package rocmPackages.gfx908.rocprim --package rocmPackages.gfx942.hipcub --package rocmPackages.gfx1150.hipfft --package rocmPackages.gfx942.hipsolver --package rocmPackages.gfx908.rpp --package rocmPackages.gfx1150.rocalution --package rocmPackages.gfx1030.hipsolver --package rocmPackages.gfx1100.miopen --package rocmPackages.gfx1150.hipsparse --package rocmPackages.gfx1030.hiprand --package rocmPackages.gfx90a.hipsolver --package rocmPackages.gfx1150.rpp --package rocmPackages.gfx1030.miopen --package rocmPackages.gfx1030.hipcub --package rocmPackages.gfx1100.hipcub --package rocmPackages.gfx942.hipfft --package rocmPackages.gfx908.hiprand --package rocmPackages.gfx1100.mivisionx --package rocmPackages.gfx1030.rocthrust --package rocmPackages.gfx90a.mivisionx --package rocmPackages.gfx90a.rocwmma --package rocmPackages.gfx908.miopen --package rocmPackages.gfx90a.hipfft --package rocmPackages.gfx908.hipsparse --package rocmPackages.gfx1100.rocwmma --package rocmPackages.gfx1150.hipblas --package rocmPackages.gfx942.rocalution --package rocmPackages.gfx942.hipblas --package rocmPackages.gfx942.rocthrust --package rocmPackages.gfx1150.rocthrust --package rocmPackages.gfx1030.rocwmma`
Commit: `ad60ff793718c10a892e38ab515719a0e9abb036`

---
### `x86_64-linux`

  :white_check_mark: 72 packages built:

- rocmPackages.gfx1030.hipblas
- rocmPackages.gfx1030.hipcub
- rocmPackages.gfx1030.hipfft
- rocmPackages.gfx1030.hiprand
- rocmPackages.gfx1030.hipsolver
- rocmPackages.gfx1030.hipsparse
- rocmPackages.gfx1030.rocalution
- rocmPackages.gfx1030.rocprim
- rocmPackages.gfx1030.rocthrust
- rocmPackages.gfx1030.rocwmma
- rocmPackages.gfx1030.rpp
- rocmPackages.gfx1100.hipblas
- rocmPackages.gfx1100.hipcub
- rocmPackages.gfx1100.hipfft
- rocmPackages.gfx1100.hiprand
- rocmPackages.gfx1100.hipsolver
- rocmPackages.gfx1100.hipsparse
- rocmPackages.gfx1100.rocalution
- rocmPackages.gfx1100.rocprim
- rocmPackages.gfx1100.rocthrust
- rocmPackages.gfx1100.rocwmma
- rocmPackages.gfx1100.rpp
- rocmPackages.gfx1150.hipblas
- rocmPackages.gfx1150.hipcub
- rocmPackages.gfx1150.hipfft
- rocmPackages.gfx1150.hiprand
- rocmPackages.gfx1150.hipsolver
- rocmPackages.gfx1150.hipsparse
- rocmPackages.gfx1150.rocalution
- rocmPackages.gfx1150.rocprim
- rocmPackages.gfx1150.rocthrust
- rocmPackages.gfx1150.rocwmma
- rocmPackages.gfx1150.rpp
- rocmPackages.gfx908.hipblas
- rocmPackages.gfx908.hipcub
- rocmPackages.gfx908.hipfft
- rocmPackages.gfx908.hiprand
- rocmPackages.gfx908.hipsolver
- rocmPackages.gfx908.hipsparse
- rocmPackages.gfx908.miopen
- rocmPackages.gfx908.mivisionx
- rocmPackages.gfx908.rocalution
- rocmPackages.gfx908.rocprim
- rocmPackages.gfx908.rocthrust
- rocmPackages.gfx908.rocwmma
- rocmPackages.gfx908.rpp
- rocmPackages.gfx90a.hipblas
- rocmPackages.gfx90a.hipcub
- rocmPackages.gfx90a.hipfft
- rocmPackages.gfx90a.hiprand
- rocmPackages.gfx90a.hipsolver
- rocmPackages.gfx90a.hipsparse
- rocmPackages.gfx90a.miopen
- rocmPackages.gfx90a.mivisionx
- rocmPackages.gfx90a.rocalution
- rocmPackages.gfx90a.rocprim
- rocmPackages.gfx90a.rocthrust
- rocmPackages.gfx90a.rocwmma
- rocmPackages.gfx90a.rpp
- rocmPackages.gfx942.hipblas
- rocmPackages.gfx942.hipcub
- rocmPackages.gfx942.hipfft
- rocmPackages.gfx942.hiprand
- rocmPackages.gfx942.hipsolver
- rocmPackages.gfx942.hipsparse
- rocmPackages.gfx942.miopen
- rocmPackages.gfx942.mivisionx
- rocmPackages.gfx942.rocalution
- rocmPackages.gfx942.rocprim
- rocmPackages.gfx942.rocthrust
- rocmPackages.gfx942.rocwmma
- rocmPackages.gfx942.rpp
