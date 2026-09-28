From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 13:09:10 +0000
Message-ID: <567803.rc4122504163@nixpkgs.nixlore.dev>
In-Reply-To: <567803.r5338953070@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.r5338953070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4122504163
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -2,6 +2,454 @@
> [...]
>  Use this page as a reference and style guide for our internal and external documentation.
>  
> +## Syntax
> +
> +As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation content should be written in [CommonMark](https://commonmark.org/) Markdown dialect.
> +
> +Additional syntax extensions are available, all of which can be used in NixOS option documentation.
> +The following extensions are currently used:

I'm not convinced the "bulk move to styleguide" is the right move.

For "syntax" specifically: syntax is not style; the styleguide should stay focused on writing style, while technical/policy/etc should live elsewhere (such as the README). Maybe there's _some_ overlap, e.g. if the docs prefer using a specific syntax, that's a stylistic choice, the one-sentence-per-line rule could also fall into a grey area between policy and style, but I don't think those forms of "style" relate directly to "writing style", if that makes sense.
