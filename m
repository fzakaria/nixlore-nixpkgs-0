From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: revise line in Fixed-point arguments of `mkDerivation`
Date: Sun, 08 Feb 2026 15:37:01 +0000
Message-ID: <488263.rc2779406726@nixpkgs.nixlore.dev>
In-Reply-To: <488263.rc2779292801@nixpkgs.nixlore.dev>
References: <488263@nixpkgs.nixlore.dev> <488263.rc2779292801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488263#discussion_r2779406726
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -513,7 +513,7 @@ Unless set to `false`, some build systems with good support for parallel buildin
>  
>  ### Fixed-point arguments of `mkDerivation` {#mkderivation-recursive-attributes}
>  
> -If you pass a function to `mkDerivation`, it will receive as its argument the final arguments, including the overrides when reinvoked via `overrideAttrs`. For example:
> +If you pass a function to `mkDerivation`, it will call the function with said functions body (the attribute set) as the argument, including the overrides when reinvoked via `overrideAttrs`. For example:

I liked it. Amended with the addition of coauthor credit.
