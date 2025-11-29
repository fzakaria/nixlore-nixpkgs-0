From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] git-latexdiff: 1.6.0 -> 1.7.1
Date: Sat, 29 Nov 2025 10:39:23 +0000
Message-ID: <463389.rc2572946724@nixpkgs.nixlore.dev>
In-Reply-To: <463389.patch.c10f03f52bf1@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev> <463389.patch.c10f03f52bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389#discussion_r2572946724
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -545,6 +546,12 @@ lib.recursiveUpdate orig rec {
>      fi
>    '';
>  
> +  # Use top-level git-latexdiff's version and src. NOTE that this derivation is
> +  # still different from top-level's `git-latexdiff`, due to __structuredAttrs
> +  # enabled unconditionally. Still though this derivation produces a funcitonal
> +  # binary.
> +  inherit git-latexdiff;

What is the reason for replacing TeX Live's own git-latexdiff with the top level one?
