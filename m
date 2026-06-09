From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_3.cccl: init at 13.3.3.3.1; cudaPackages_13_3.cuda_cccl: alias to cccl
Date: Tue, 09 Jun 2026 14:09:20 +0000
Message-ID: <528773.c4660621135@nixpkgs.nixlore.dev>
In-Reply-To: <528773@nixpkgs.nixlore.dev>
References: <528773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528773#issuecomment-4660621135
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if you renamed the file to `cccl.nix` and made the `pname` conditional on the CUDA version so you can make the alias for `cuda_cccl` unconditional and we can migrate all users.
Although, maybe that's disingenuous... but one of my concerns is having two attribute names for cccl visible, with no path to removing the old one until we stop supporting CUDA 13.2 and earlier in tree.
Thoughts?
