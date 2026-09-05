From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31-macport: init
Date: Sat, 05 Sep 2026 16:47:25 +0000
Message-ID: <560007.rc3941302446@nixpkgs.nixlore.dev>
In-Reply-To: <560007.rc3940687734@nixpkgs.nixlore.dev>
References: <560007@nixpkgs.nixlore.dev> <560007.rc3940687734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560007#discussion_r3941302446
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -130,16 +139,39 @@ in
> [...]
>      ];
>    });
> +
> +  emacs31-macport = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs-mac";
> +    version = "31.1.50";
> +    variant = "macport";
> +    rev = "617ada906640ac5694cbec9f5fccf2246b17e21d"; # Tip of emacs-mac-31 as of 2026-09-02

https://github.com/jdtsmith/emacs-mac/issues/147
