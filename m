From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 21:18:01 +0000
Message-ID: <509970.rc3089423737@nixpkgs.nixlore.dev>
In-Reply-To: <509970.rc3089072394@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.rc3089072394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3089423737
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,32 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
>  Unless set to `false`, some build systems with good support for parallel building including `cmake`, `meson`, and `qmake` will set it to `true`.
>  
> +#### `__structuredAttrs` {#var-stdenv-__structuredAttrs}
> +
> +`__structuredAttrs` defines how derivation attributes are passed to the builder.
> +
> +If enabled, a shell script and a JSON representation of the derivation attributes are created.
> +

No, this is replacing a blank line (`\n\n`) with a single linebreak (`\n`).

Blank lines cause paragraph breaks (``). Single newlines are rendered as normal spaces.

(Also, 'escaped' newlines get rendered as a line break: ` \\\n` → `
`).

The one-sentence-per-line rule is about keeping the markdown sources maintainable and reviewable. Paragraph breaks are about making the rendered output readable.
