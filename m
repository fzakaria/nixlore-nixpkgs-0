From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Mon, 26 Jan 2026 20:52:24 +0000
Message-ID: <484031.c3801700556@nixpkgs.nixlore.dev>
In-Reply-To: <484031@nixpkgs.nixlore.dev>
References: <484031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484031#issuecomment-3801700556
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remind me, does this affect all versions of CUDA? If that includes CUDA 13.0, do we need to package cuda_crt instead of cuda_nvcc (I can't remember if cuda_crt is the one that provides the CRT headers, if we copy them into cuda_nvcc, or something else).
