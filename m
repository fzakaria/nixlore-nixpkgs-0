From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Tue, 27 Jan 2026 00:56:42 +0000
Message-ID: <484006.c3802521213@nixpkgs.nixlore.dev>
In-Reply-To: <484006@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#issuecomment-3802521213
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @lunova, 

I've been trying to figure that out. It's surprisingly hard to find all the knobs to change which gpus are targeted by different packages. Would this be a good reason to add a global `config.rocmGpuTargets` or similar?

I will rework this commit with the suggestions you have provided.
