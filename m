From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 19:04:36 +0000
Message-ID: <528448.rc3364785100@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363618386@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363618386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364785100
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -105,6 +105,36 @@ let
>      };
>  in
>  {
> +  emacs31 = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs";
> +    version = "31.0.90";

I’ve uploaded the latest changes, dropping the mirror altogether.
I want to split the commit in at least three, for clarity:
- update of the changelog URL
- migration to use fetchgit (which affects minimally to the mac variant, because of the srcRepo flip)
- addition of the emacs31 artifacts

I won't be able to work for a couple of hours, though.
Thanks for your help, @jian-lin. It's been fun.
