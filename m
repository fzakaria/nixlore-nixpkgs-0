From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Mon, 12 Oct 2026 10:44:20 +0000
Message-ID: <572065.rc4247126978@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232324183@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4247126978
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -197,110 +76,11 @@ Watermelon
> [...]
> -:::
> -
> -Only acts on ASCII characters.
> -Unicode characters are passed through unchanged.
> -````
> +* prose follows the [style guide](./styleguide.md);
> +* source file follows custom [markdown syntax](#syntax);
> +* technical writing follows [Diátaxis](https://nix.dev/contributing/documentation/diataxis).

I think this is where the docs are quite unclear, and to press on a clarification will do wonders for the documentation efforts! :) 

As for Diátaxis – is it not the case that we intend to use it? That seems to be the statement at `Nix.dev`. 

As for all writing to follow the `styleguide.md`, I believe that the `## Syntax` section can later be refactored into its own file – I also see how it can find a place in `styleguide.md`, by further dividing the file in more structure `##` subheadings.
