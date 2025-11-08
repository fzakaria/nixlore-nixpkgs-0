From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: Add `cuda_nvcc` to buildDeps if building with cuda.
Date: Sat, 08 Nov 2025 12:10:39 +0000
Message-ID: <459164.c3506489959@nixpkgs.nixlore.dev>
In-Reply-To: <459164@nixpkgs.nixlore.dev>
References: <459164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459164#issuecomment-3506489959
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of adding it to `buildInputs`, would you mind changing the line in `configureFlags` to
> 
> ```nix
> ++ lib.optionals enableCuda [ "--with-cuda=${cudaPackages.cuda_nvcc}" ]
> ```
> 
> other than that, looks good!

I also removed it from `nativeBuildInputs`. Maybe that's correct? :P
