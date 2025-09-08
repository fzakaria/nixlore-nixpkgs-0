From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: add manual entry
Date: Mon, 08 Sep 2025 16:49:34 +0000
Message-ID: <430257.rc2330807706@nixpkgs.nixlore.dev>
In-Reply-To: <430257.patch.3ffa8c334681@nixpkgs.nixlore.dev>
References: <430257@nixpkgs.nixlore.dev> <430257.patch.3ffa8c334681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430257#discussion_r2330807706
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -69,6 +69,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      description = "Extremely fast Python package installer and resolver, written in Rust";
> +    longDescription = ''
> +      `uv` manages project dependencies and environments, with support for lockfiles, workspaces, and more.
> +
> +      Due to `uv`'s (over)eager fetching of dynamically-linked Python executables,
> +      as well as vendoring of dynamically-linked libraries within Python modules distributed via PyPI,
> +      NixOS users can run into issues when managing Python projects.
> +      See the Nixpkgs Reference Manual entry for `uv` for information on how to mitigate these issues.

Will this be rendered as a link by search.nixos.org?

```suggestion
      See the [Nixpkgs Reference Manual entry for `uv`](https://nixos.org/manual/nixpkgs/unstable/#sec-uv) for information on how to mitigate these issues.
```
