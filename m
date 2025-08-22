From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Fri, 22 Aug 2025 17:07:06 +0000
Message-ID: <435547.c3215038732@nixpkgs.nixlore.dev>
In-Reply-To: <435547@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#issuecomment-3215038732
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can't see my mistake. Do job names not support dynamic expressions? We use them for matrix jobs all the time... maybe this only works for these, so I need to turn this into a matrix job? Ugh...
> 
> Bizarre. I wonder if this is an oversight in some GHA internal optimisation? It's strange that it removes the `${{ }}` syntax but then just treats the expression as a literal string!
> 
> If it is fixed by the job being a matrix, I wonder if `strategy: matrix` is enough, with a singleton list matrix whose values are not used?

Came up with a different, imho much better, because less hacky, approach in #435929.
