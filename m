From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 08:51:00 +0000
Message-ID: <509970.rc3085202051@nixpkgs.nixlore.dev>
In-Reply-To: <509970.rc3082598299@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.rc3082598299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3085202051
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,14 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
>  
>  Unless set to `false`, some build systems with good support for parallel building including `cmake`, `meson`, and `qmake` will set it to `true`.
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` changes the way derivation attributes are passed to the builder. If set to true, the other derivation attributes are serialised into a file in JSON format, instead of being exported as bash environment variables. This means that environment variables needed for the build process *must* be added to the `env` attribute, otherwise they will not be exported.

I've reworked it, what do you think now?
