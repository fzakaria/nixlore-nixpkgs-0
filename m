From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 29 Apr 2026 05:41:31 +0000
Message-ID: <477149.rc3158837922@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3157059773@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3157059773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3158837922
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,61 @@ following are specific to `buildPythonPackage`:
> [...]
> +Therefore the final state of these attributes can be accessed via `finalAttrs.passthru.${name}`.
> +[`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs) can override them using the `passthru = prevAttrs.passthru // { foo = "bar"; }` pattern.
> +Such arguments include:
> +
> +- `disabled`
> +- `pyproject`
> +- `format`
> +- `build-system`, `dependencies` and `optional-dependencies`

> Feels odd to have the first three as bullets and these last three listed inline.

I agree. This was written this way because of these 3 belonging to a category of python inputs, but this is kind of clear if you have reached this section of the docs, and putting them one after another makes this clear enough.
