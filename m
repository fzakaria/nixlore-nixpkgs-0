From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cccl: build from source
Date: Thu, 19 Nov 2026 01:27:45 +0000
Message-ID: <587421.c6996831370@nixpkgs.nixlore.dev>
In-Reply-To: <587421@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421#issuecomment-6996831370
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes like this one need to be handled very carefully -- I remain unconvinced by the compatibility arguments NVIDIA makes in their description of CCCL. I recall running into arcane and hard to troubleshoot errors when I previously tried to package from source and use newer versions of CCCL than what shipped with various releases.

What's been done to build and test packages against the other versions of CUDA in tree to ensure there's no/limited breakage?
