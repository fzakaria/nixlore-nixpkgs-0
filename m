From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: don't set default nvcc arch flags
Date: Mon, 29 Jun 2026 16:55:26 +0000
Message-ID: <536525.c4835012695@nixpkgs.nixlore.dev>
In-Reply-To: <536525@nixpkgs.nixlore.dev>
References: <536525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536525#issuecomment-4835012695
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are the desired set of CUDA capabilities passed to CMake?

I would have expected setting CUDA_ARCH_LIST in cmakeFlagsArray (contains whitespace, cmakeFlags if structured attributes are enabled) using some of the values from cudaPackages.flags.
