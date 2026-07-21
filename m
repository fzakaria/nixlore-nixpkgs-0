From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:17:48 +0000
Message-ID: <543682.rc3620893145@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620893145
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -135,30 +156,30 @@ buildNpmPackage (finalAttrs: {
> [...]
> -* `npmInstallFlags`: Flags to pass to `npm ci`.
> -* `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
> -* `npmPackFlags`: Flags to pass to `npm pack`.
> -* `npmPruneFlags`: Flags to pass to `npm prune`. Defaults to the value of `npmInstallFlags`.
> -* `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter. These scripts are defined in `package.json`.
> -* `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`. Defaults to `pkgs.nodejs`.
> -* `npmDeps`: The dependencies used to build the npm package. Especially useful to not have to recompute workspace dependencies.
> +* `npmDepsHash`: Output hash of the project's dependencies. Compute it with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).

This should be its own PR.
