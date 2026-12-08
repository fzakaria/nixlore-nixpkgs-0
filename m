From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: fix the passthru test with cudaSupport
Date: Tue, 08 Dec 2026 02:49:14 +0000
Message-ID: <598986.c7503980803@nixpkgs.nixlore.dev>
In-Reply-To: <598986@nixpkgs.nixlore.dev>
References: <598986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598986#issuecomment-7503980803
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on x86 linux, and CUDA matrix multiply works on RTX 3070.  cuda_nvcc and cuda_cudart are required.

On the Mac M5, the CPU test crashes on a missing libomp.

I think this is good to go
