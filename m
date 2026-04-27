From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: support rocm/cuda builds without needing manual --rocm-path/etc.
Date: Mon, 27 Apr 2026 17:34:05 +0000
Message-ID: <514089.c4329159454@nixpkgs.nixlore.dev>
In-Reply-To: <514089@nixpkgs.nixlore.dev>
References: <514089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514089#issuecomment-4329159454
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` doesn't pick up the ROCm/CUDA-only changes but I can confirm they build locally

Packages built using this LLVM also run as expected on ROCm (can't verify CUDA locally)
