From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Tue, 29 Sep 2026 11:58:12 +0000
Message-ID: <567803.rc4133134285@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4122504163@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4122504163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4133134285
X-GitHub-Login: paotsaq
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

The bulk move was definitely not a good move; I think it just made it slightly more confusing.

I'm interested in making the documentation more clear and accessible, and I think the `doc/README.md` can still be further worked to reduce overlap with the `styleguide.md`. I also wonder where general instructions for creating documentation should exist.

I reverted the change, and I will come back to it on a later occasion.
