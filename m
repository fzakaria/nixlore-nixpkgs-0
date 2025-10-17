From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 17 Oct 2025 07:23:33 +0000
Message-ID: <437723.c3414205478@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3414205478
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New changes:

- various other fixes as a result of stubs not being directly available within `lib`
- fixed cupy build by removing support for libcusparse_lt since cupy requires a very old version
- fixed the derivation for libcublasmp so it should build now that we've got libnvshmem
