From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Wed, 24 Sep 2025 15:21:29 +0000
Message-ID: <442479.c3329336674@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3329336674
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't test but AFAICT we've merged this PR in the state where
> 
> * we unbreak `NIX_DEBUG=4` derivations,
> * at the cost of breaking python packages that were not broken before?

No, I reverted the commits to no longer touch any python packages. We only edit `pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh`
