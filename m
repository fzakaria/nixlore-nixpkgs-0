From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:18:37 +0000
Message-ID: <543682.rc3620898181@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620898181
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -135,30 +156,30 @@ buildNpmPackage (finalAttrs: {
> [...]
> +* `makeWrapperArgs`: Flags passed to `makeWrapper` for the executables that invoke the generated `.js` with `node`. `package.json` defines those executables.
> +* `nodejs`: The `nodejs` package to build against. The corresponding `npm` ships with this `node`. Defaults to `pkgs.nodejs`.
> +* `npmDeps`: Prebuilt dependencies derivation. Useful when workspace dependencies would otherwise be recomputed.
>  
>  #### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
>  
> -`prefetch-npm-deps` is a Nixpkgs package that calculates the hash of the dependencies of an npm project ahead of time.
> +`prefetch-npm-deps` is a Nixpkgs package that calculates the hash of an npm project's dependencies ahead of time. Run it against the `package-lock.json` in the project root:

Add line breaks before "Run"
So the instruction stands out
