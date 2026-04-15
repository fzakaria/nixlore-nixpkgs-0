From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 16:40:14 +0000
Message-ID: <509970.rc3087988729@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3087988729
X-GitHub-Login: MattSturgeon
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

Very nit-picky,[^1] but only one of these links is "nix language", the other two are more general "nix" docs.

"nix language" does a good enough job of distinguishing from nixpkgs, so it's fine as is.

Alternatives could be "upstream nix documentation", "nix documentation"?


```suggestion
See the upstream nix documentation for more detail:
```

[^1]: Feel free to disregard
