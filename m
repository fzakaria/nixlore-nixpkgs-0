From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:51:41 +0000
Message-ID: <437934.rc2307850353@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307817916@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307817916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307850353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
>  Note that 16GB memory is the recommended minimum, while with less than 8GB memory evaluation time suffers greatly.
> +
> +## Local eval with rebuilds / comparison
> +
> +To compare two commits locally, first run the following on the baseline commit:
> +
> +```
> +BASELINE=$(nix-build ci -A eval.all --no-out-link)

True. But it's also used above, in the second one of the "basic" commands. And there it doesn't make sense at all.
