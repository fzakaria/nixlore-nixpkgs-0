From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for fetcher `fetchMavenArtifact`
Date: Sun, 26 Apr 2026 20:31:28 +0000
Message-ID: <504117.rc3144115524@nixpkgs.nixlore.dev>
In-Reply-To: <504117.patch.d676343f4562@nixpkgs.nixlore.dev>
References: <504117@nixpkgs.nixlore.dev> <504117.patch.d676343f4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504117#discussion_r3144115524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1027,3 +1027,39 @@ fetchItchIo {
> [...]
> +- `urls` (optional): list of alternative URLs pointing to the JAR file;
> +- `meta` (optional): the derivation's metadata.
> +
> +It also accepts any other argument that can be passed to `fetchurl`.
> +
> +Only one of `url` or `urls` can be specified.
> +If neither is provided, `repos` defaults to the most common Maven repositories (see [here](../../pkgs/build-support/fetchmavenartifact/default.nix)).
> +If `url` or `urls` is specified, it takes precedence over `repos`.

```suggestion
Only one of `url` or `urls` can be specified and they take precedence over `repos`.
If neither `url` or `urls` is provided, `repos` defaults to the most common Maven repositories (see [here](../../pkgs/build-support/fetchmavenartifact/default.nix)).
```
