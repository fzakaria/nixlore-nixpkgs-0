From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages: add gfx1151 to gpuTargets
Date: Fri, 05 Sep 2025 18:27:56 +0000
Message-ID: <440359.c3259363440@nixpkgs.nixlore.dev>
In-Reply-To: <440359@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359#issuecomment-3259363440
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this for `rocmPackages.{clr, rocwmma, hipblas, rocblas, rocm-smi}`. These are the rocm dependencies required to build [llama.cpp](https://github.com/ggml-org/llama.cpp/tree/master/) for the Strix Halo target.
