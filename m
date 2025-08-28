From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 06:42:13 +0000
Message-ID: <431973.c3232153005@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3232153005
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build with this PR applied and got:
```
torch> /build/pytorch/torch/csrc/profiler/stubs/cuda.cpp:4:10: fatal error: nvtx3/nvtx3.hpp: No such file or directory
torch>     4 | #include <nvtx3/nvtx3.hpp>
torch>       |          ^~~~~~~~~~~~~~~~~
torch> compilation terminated.
```
