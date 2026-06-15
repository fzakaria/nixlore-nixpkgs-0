From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min: drop
Date: Mon, 15 Jun 2026 09:12:11 +0000
Message-ID: <531896.rc3412310337@nixpkgs.nixlore.dev>
In-Reply-To: <531896.patch.f7c8efc098be@nixpkgs.nixlore.dev>
References: <531896@nixpkgs.nixlore.dev> <531896.patch.f7c8efc098be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531896#discussion_r3412310337
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min/package.nix b/pkgs/by-name/mi/min/package.nix
> @@ -1,44 +0,0 @@
> -{

I'm no min user, but the upstream documentation explains the feature flag
`-d:nopcre`, which effectively drops...


> [...] regular expressions and the following symbols will not be exposed by the [global Module](https://min-lang.org/reference-global/):
> 
>     [search](https://min-lang.org/reference-global#op-search)
>     [match?](https://min-lang.org/reference-global#op-match?)
>     [search-all](https://min-lang.org/reference-global#op-search-all)
>     [replace](https://min-lang.org/reference-global#op-replace)
>     [replace-apply](https://min-lang.org/reference-global#op-replace-apply)

Maybe dropping just this subset is a little less invasive than dropping the package alltogether.

Also, as the upstream project is active, did you ask the maintainer for a bump to pcre2?

These two measures could go a long way :)
