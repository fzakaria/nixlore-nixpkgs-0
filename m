From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 19:47:13 +0000
Message-ID: <437723.c3474672706@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3474672706
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I can later prepare a more detailed post-mortem explaining the context behind the PR, and in particular the back'n'forth we've been having in the weekly meetings which complement the review process, but my bottom line is: the process was justified-enough for CUDA-internal changes, the other changes are SciComp leaf packages and the changes to `check-meta.nix` and `top-level/config.nix`. The first two categories do not or are not meant to interfere with the release process. The last category is what I suggest we revert in the "conservative" path in https://github.com/NixOS/nixpkgs/pull/437723/#issuecomment-3471044964
