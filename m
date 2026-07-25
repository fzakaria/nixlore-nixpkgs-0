From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.44.0 -> 0.45.0
Date: Sat, 25 Jul 2026 18:58:21 +0000
Message-ID: <545669.rc3650824860@nixpkgs.nixlore.dev>
In-Reply-To: <545669.rc3650759967@nixpkgs.nixlore.dev>
References: <545669@nixpkgs.nixlore.dev> <545669.rc3650759967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545669#discussion_r3650824860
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

Seems like the move to 0.16.0 is [already being worked on](https://github.com/dakra/ghostel/pull/563) :)

I think we should just merge this PR, the next version bump will probably require upgrading zig anyway
