From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Wed, 20 Aug 2025 12:47:12 +0000
Message-ID: <434360.rc2288056136@nixpkgs.nixlore.dev>
In-Reply-To: <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2288056136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -896,6 +896,15 @@ If `fetchSubmodules` is `true`, `fetchFromSourcehut` uses `fetchgit`
> [...]
> +## `fetchFromRadicle` {#fetchfromradicle}
> +
> +This is used with Radicle repositories. The arguments expected are similar to `fetchgit`.
> +
> +Requires a `seed` argument (e.g. `seed.radicle.xyz` or `rosa.radicle.xyz`) and a `repo` argument
> +(the repository id *without* the `rad:` prefix). Also accepts an optional `node` argument which
> +contains the id of the node from which to fetch the specified ref. If `node` is `null` (the
> +default), a canonical ref is fetched instead.

Should we add an example?
