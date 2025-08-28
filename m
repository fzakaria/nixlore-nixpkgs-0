From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:48:49 +0000
Message-ID: <437934.rc2307842994@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307768315@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307768315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307842994
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
> -- `chunkSize`: The number of attributes that are evaluated simultaneously on a single core.
> +- `--arg chunkSize`: The number of attributes that are evaluated simultaneously on a single core.
>    Lowering this decreases memory usage at the cost of increased evaluation time.
>    If this is too high, there won't be enough chunks to process them in parallel, and will also increase evaluation time.
> -- `evalSystems`: The set of systems for which `nixpkgs` should be evaluated.
> +  The default is 5000.
> +  Example: `--arg chunkSize 10000`
> +- `--arg evalSystems`: The set of systems for which `nixpkgs` should be evaluated.

I was half-way into it (before your comment!) and then thought "nah, this is probably more relevant for those working *on* CI, not *with* CI". But not sure...
