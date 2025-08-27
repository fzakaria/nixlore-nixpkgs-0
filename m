From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 16:14:53 +0000
Message-ID: <431973.c3228870017@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3228870017
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should bump aotriton to 0.10b for SWA support, I'll propose a PR for it.

https://github.com/pytorch/pytorch/blob/379ebdaf5e2fbf387de297f673254d005e583b31/aten/src/ATen/native/transformers/hip/flash_attn/aot/mha_all_aot.hip#L96-L119
