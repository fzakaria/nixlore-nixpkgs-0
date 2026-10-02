From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/styleguide: separate quoted examples to render as multiple lines
Date: Fri, 02 Oct 2026 00:30:23 +0000
Message-ID: <567393.rc4161811579@nixpkgs.nixlore.dev>
In-Reply-To: <567393.rc4161802047@nixpkgs.nixlore.dev>
References: <567393@nixpkgs.nixlore.dev> <567393.rc4161802047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567393#discussion_r4161811579
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -341,18 +357,20 @@ Use descriptive link text. Never use "click here" or "this link."
> [...]
>  > Read the `[NixOS module system guide](url)`.
> 
>  Only link when the destination is directly relevant, not for generic background context (sometimes known as "Wikipedia-style links"). Readers feel obligated to click links, fearing they'll miss something important. Don't send them to a generic article about a technology when they're looking for how *your* system uses it.
> 
>  **Don't:**
> 
> -> Our software uses [SQLite](https://sqlite.org/) for storage.
> +> Our software uses [SQLite](https://sqlite.org/) for storage.

That said, a line break may not have actually been intended here; in Nixpkgs docs we format markdown using [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line), even when we want the sentences to be rendered _without_ linebreaks.
