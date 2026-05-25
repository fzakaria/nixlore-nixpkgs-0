From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Mon, 25 May 2026 07:07:46 +0000
Message-ID: <523729.rc3296597342@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3295263340@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3295263340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3296597342
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,20 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
>    )
>    ```
>  
> +- To exclude a package from a collection, use

I've now documented your approach instead. It's indeed better and avoids having two solutions to the same problem. Thanks again for pointing this out!
