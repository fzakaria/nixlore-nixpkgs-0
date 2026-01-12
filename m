From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 12 Jan 2026 18:46:55 +0000
Message-ID: <477149.rc2683473720@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2668348181@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2668348181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2683473720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,60 @@ following are specific to `buildPythonPackage`:
> [...]
> +```
> +
> +See the [general documentation on fixed-point arguments](#chap-build-helpers-finalAttrs) for more details on the benefits of this pattern.
> +
> +::: {.note}
> +
> +Some `buildPythonPackage`/`buildPythonApplication` arguments are passed down indirectly to `stdenv.mkDerivation` via `passthru`.
> +Therefore the final states of these attributes can be accessed via `finalAttrs.passthru.${name}`, and they can be overridden via [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs) under the `passthru` attribute.

Thanks @MattSturgeon for the suggestions, I took the latter one. I took the opportunity of this PR to modify another `packageOverrides` example in the same document that I find way too complex. Reviews are more then welcome.
