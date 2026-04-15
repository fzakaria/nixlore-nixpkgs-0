From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 18:53:29 +0000
Message-ID: <509970.rc3088703346@nixpkgs.nixlore.dev>
In-Reply-To: <509970.rc3088095926@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.rc3088095926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088703346
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder.
> +
> +If set to true, two files are created, {file}`.attrs.sh` and {file}`.attrs.json`, as well as the environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE`, which point to the exact location of their respective file, both in a build, and in a {command}`nix-shell`.
> +
> +{file}`.attrs.json` contains the (other) derivation attributes serialised into JSON format.

I meant apart from `__structuredAttrs`, but i can see how it's confusing. This sentence was removed anyway ;)
