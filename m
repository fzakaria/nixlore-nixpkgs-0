From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp-vulkan: master-703-bb90bfa -> master-719-f440ad9
Date: Fri, 05 Jun 2026 01:58:12 +0000
Message-ID: <524875.c4627468104@nixpkgs.nixlore.dev>
In-Reply-To: <524875@nixpkgs.nixlore.dev>
References: <524875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524875#issuecomment-4627468104
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 510227 524875 486194 486192` on x86_64-linux NixOS 26.05, batched across the 4 sibling PRs:

```
:white_check_mark: 4 packages built per PR:
  - stable-diffusion-cpp
  - stable-diffusion-cpp-cuda
  - stable-diffusion-cpp-rocm
  - stable-diffusion-cpp-vulkan
```

All four variants (cpu, cuda, rocm, vulkan) build clean. CUDA exercised via `NIXPKGS_ALLOW_UNFREE=1`.
