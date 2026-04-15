From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 20:04:43 +0000
Message-ID: <509970.rc3089058060@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3089058060
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,32 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +
> +`__structuredAttrs` defines how derivation attributes are passed to the builder.
> +
> +If enabled, a shell script and a JSON representation of the derivation attributes are created.
> +
> +The environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE` point to the exact location of these files.
> +
> +Attributes intended to be _exported_ as environment variables must must be defined in the `env` attribute.

```suggestion
Attributes intended to be _exported_ as environment variables must be defined in the `env` attribute.
```
