From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Wed, 23 Sep 2026 08:29:54 +0000
Message-ID: <539283.c5791606459@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#issuecomment-5791606459
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this does not work:
> 
> ```
> blas.override {
>     blasProvider = mkl-gnulibs;
>   }
> ```
> 
> As the `blas`/`lapack` derivations are built to expect regular `.so` files afaict

Thanks for pointing this out. In the second-last commit I added a comment documenting this limitation.

I then had a go with Claude to see if we could do better, and the last commit on this PR solves this problem, too, I believe. Please take a look, @kilyanni.
