From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 16:32:35 +0000
Message-ID: <528448.rc3363998075@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363618386@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363618386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3363998075
X-GitHub-Login: jian-lin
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

Treating prelease as a variant is semantically wrong.  In addition, the repeating of pretest maintainers is quite ugly.

re changelog:

IMHO, pretests having broken changelog links is not a big issue.  That being said, we can point changelog of mainline variant to savannah cgit so that both pretest and non-pretest can share the same chagelog link template.
