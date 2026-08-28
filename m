From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 28 Aug 2026 17:52:48 +0000
Message-ID: <503891.r5053659678@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#pullrequestreview-5053659678
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

no need to touch petsc, just symlink include/suitesparse/* to include/*

See 
1. https://github.com/NixOS/nixpkgs/pull/485208#issuecomment-3827417324
2. https://github.com/spack/spack-packages/blob/9a7f32a93e4096ca0747ac19a10f77f9d2762786/repos/spack_repo/builtin/packages/suite_sparse/package.py#L324
