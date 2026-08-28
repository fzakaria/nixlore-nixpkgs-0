From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 28 Aug 2026 18:12:18 +0000
Message-ID: <503891.c5456094980@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#issuecomment-5456094980
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no need to touch petsc, just symlink include/suitesparse/* to include/*
> 
> See
> 
>     1. [#485208 (comment)](https://github.com/NixOS/nixpkgs/pull/485208#issuecomment-3827417324)
> 
>     2. https://github.com/spack/spack-packages/blob/9a7f32a93e4096ca0747ac19a10f77f9d2762786/repos/spack_repo/builtin/packages/suite_sparse/package.py#L324

@qbisi Thanks for that. It definitely simplifies the diff quite a bit. I wasn't sure if there's any protocol for re-arranging headers in packages like this.
