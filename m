From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.setupCudaHook: include nvcc in CUDAToolkit_ROOT
Date: Sat, 25 Jul 2026 13:17:36 +0000
Message-ID: <545542.c5078625166@nixpkgs.nixlore.dev>
In-Reply-To: <545542@nixpkgs.nixlore.dev>
References: <545542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545542#issuecomment-5078625166
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already was the case for enable_language(CUDA) and we ha fled the dependency the opposite way, by propagating the hook from nvcc. Need a closer look, but from a glance feel unsure about both of the prs

On 25 July 2026 09:13:19 UTC, "nixpkgs-ci[bot]" ***@***.***> wrote:
>@nixpkgs-ci[bot] requested review from @NixOS/cuda-maintainers on: NixOS/nixpkgs#545542 cudaPackages.setupCudaHook: include nvcc in CUDAToolkit_ROOT.
>
