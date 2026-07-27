From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.44.0 -> 0.45.0
Date: Mon, 27 Jul 2026 15:21:30 +0000
Message-ID: <545669.rc3658522438@nixpkgs.nixlore.dev>
In-Reply-To: <545669.rc3650759967@nixpkgs.nixlore.dev>
References: <545669@nixpkgs.nixlore.dev> <545669.rc3650759967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545669#discussion_r3658522438
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -54,13 +54,13 @@ in
>  melpaBuild (finalAttrs: {
>    pname = "ghostel";
>  
> -  version = "0.44.0";
> +  version = "0.45.0";

> This is presumably offtopic for ghostel:

You're absolutely right. If we want to reuse other dependencies in nixpkgs for zig, we should let zig ecosystem supports it like guix's rust or nixpkgs' haskell.

By the way, another issue of share dependenies is the version compatibilities, like pypi, quciklisp, etc.
