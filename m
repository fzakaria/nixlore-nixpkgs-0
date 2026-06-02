From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Tue, 02 Jun 2026 13:41:55 +0000
Message-ID: <523729.rc3341622788@nixpkgs.nixlore.dev>
In-Reply-To: <523729.patch.fb957e8b7c00@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.patch.fb957e8b7c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3341622788
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,21 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
> [...]
> +  ```
> +
> +- To exclude a package from a collection, use an empty override as below:
> +  ```nix
> +  texliveBasic.withPackages (
> +    ps: with ps; [
> +      collection-bibtexextra
> +      { pname = "bib2gls"; }

Wait, this actually works? Do we want this to work? How does it work?
