From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.44.0 -> 0.45.0
Date: Sat, 25 Jul 2026 18:46:50 +0000
Message-ID: <545669.rc3650807438@nixpkgs.nixlore.dev>
In-Reply-To: <545669.rc3650759967@nixpkgs.nixlore.dev>
References: <545669@nixpkgs.nixlore.dev> <545669.rc3650759967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545669#discussion_r3650807438
X-GitHub-Login: rohan-datar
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

I don't like it, but it does seem like zig isn't going to release another version in the 0.15.x tree and pinning the exact revision likely means that building this package would require consumers to build zig from source.

IMO, it's probably fine to leave it as it is now, and keep an eye on what gets pinned upstream.
