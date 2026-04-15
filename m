From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 18:17:10 +0000
Message-ID: <509970.rc3088522247@nixpkgs.nixlore.dev>
In-Reply-To: <509970.rc3087972631@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.rc3087972631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088522247
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +This means that attributes intended as environment variables needed for the build process *must* be added to the {option}`env` attribute.
> +
> +::: {.warning}
> +`__structuredAttrs` is a complete replacement for the way attributes are handled currently, and is the preferred default.
> +
> +All new top level packages must enable `__structuredAttrs`.
> +
> +When set to true, other advanced attributes such as {option}`allowedReferences`, {option}`allowedRequisites`, {option}`disallowedReferences` and {option}`disallowedRequisites`, {option}`maxSize`, and {option}`maxClosureSize` will have no effect.

whoops, will fix
