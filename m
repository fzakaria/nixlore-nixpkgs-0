From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 18:21:54 +0000
Message-ID: <509970.rc3088545061@nixpkgs.nixlore.dev>
In-Reply-To: <509970.rc3087988729@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.rc3087988729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088545061
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +`__structuredAttrs` is a complete replacement for the way attributes are handled currently, and is the preferred default.
> +
> +All new top level packages must enable `__structuredAttrs`.
> +
> +When set to true, other advanced attributes such as {option}`allowedReferences`, {option}`allowedRequisites`, {option}`disallowedReferences` and {option}`disallowedRequisites`, {option}`maxSize`, and {option}`maxClosureSize` will have no effect.
> +:::
> +
> +See the nix language documentation for examples and more information:

> Very nit-picky,[1](https://github.com/NixOS/nixpkgs/pull/509970#user-content-fn-1-0047e053313a08a9c5139c8625e7c198) but ...

No worries, this what review is for :). 

I also considered adding https://nixos.mayflower.consulting/blog/2020/01/20/structured-attrs/ to the list, but decided against it since it was not official `nix language` documentation. 

I also don't know how up to date the information is....

Do you think it should be added to the list?
