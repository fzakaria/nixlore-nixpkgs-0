From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Sun, 24 May 2026 21:35:50 +0000
Message-ID: <523729.rc3295336510@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3295263340@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3295263340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3295336510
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

I will need some sleep and come back to document this approach tomorrow.
Maybe I'll understand why only the first one of the duplicates ends up in the resulting derivation (I have yet to find the spot in the code which guarantees this.)
