From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: better cudaCapability selection
Date: Thu, 07 May 2026 14:59:12 +0000
Message-ID: <516450.c4398258286@nixpkgs.nixlore.dev>
In-Reply-To: <516450@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450#issuecomment-4398258286
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My recollection was that when building with architecture specific capabilities (https://developer.nvidia.com/blog/nvidia-blackwell-and-nvidia-cuda-12-9-introduce-family-specific-architecture-features/#architecture-specific_feature_set_introduced_in_nvidia_hopper) you shouldn’t specify multiple since it’s non-portable.
I think it’s a larger issue that GPU burn only compiles for a single architecture regardless of what’s specified and would prefer to see it patched.
What kind of failures/problems do you expect if GPU burn is built with the architecture specific capability?
