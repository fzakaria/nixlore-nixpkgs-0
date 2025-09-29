From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Mon, 29 Sep 2025 06:35:16 +0000
Message-ID: <437723.c3345226496@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3345226496
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Touched up the CUDA capabilities and rebased on master/fixed a merge conflict in `onnxruntime`.

Still haven't had a chance to rework the capability handling to support Thor. I'm fairly certain I'm going to need to rewrite `_cuda.lib.getRedistSystem` so it takes a CUDA version, list of CUDA capabilities, and Nix system instead of just a boolean for presence of a Jetson capability and Nix system.
