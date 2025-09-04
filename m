From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix typos in md files
Date: Thu, 04 Sep 2025 12:51:15 +0000
Message-ID: <439306.rc2322018078@nixpkgs.nixlore.dev>
In-Reply-To: <439306.patch.1e82a2f358a5@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev> <439306.patch.1e82a2f358a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306#discussion_r2322018078
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -415,7 +415,7 @@ This syntax is taken from [CommonMark](https://spec.commonmark.org/0.30/#link-re
>  #### Typographic replacements
>  
>  Typographic replacements are enabled.
> -Check the [list of possible replacement patterns check](https://github.com/executablebooks/markdown-it-py/blob/3613e8016ecafe21709471ee0032a90a4157c2d1/markdown_it/rules_core/replacements.py#L1-L15).
> +Check the [list of possible replacement patterns checked](https://github.com/executablebooks/markdown-it-py/blob/3613e8016ecafe21709471ee0032a90a4157c2d1/markdown_it/rules_core/replacements.py#L1-L15).

I think neither of the two variants is particularly good. How about just:

```suggestion
Check the [list of possible replacement patterns](https://github.com/executablebooks/markdown-it-py/blob/3613e8016ecafe21709471ee0032a90a4157c2d1/markdown_it/rules_core/replacements.py#L1-L15).
```
