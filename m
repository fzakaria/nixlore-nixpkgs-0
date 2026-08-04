From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 15:21:23 +0000
Message-ID: <498040.c5181094532@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5181094532
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW https://github.com/NixOS/nixpkgs/pull/526691 doesn't fix the tokenspeed-triton error, but this is unrelated to the vLLM package itself. We know the CUDA path works, so we just need to have a consumer in nixpkgs that actually tries to build these dependencies.

No reason to block the merge IMO.
