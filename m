From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.29 -> 0.0.31
Date: Tue, 26 May 2026 05:11:26 +0000
Message-ID: <524309.rc3301351098@nixpkgs.nixlore.dev>
In-Reply-To: <524309.patch.851cbf9e1e9a@nixpkgs.nixlore.dev>
References: <524309@nixpkgs.nixlore.dev> <524309.patch.851cbf9e1e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524309#discussion_r3301351098
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
> @@ -11,21 +11,21 @@
> [...]
> +    hash = "sha256-0eESaBe9FGqDrAumS8ANEEaB4FgbZsgWX1487J3Li4I=";
>    };
>  
> -  vendorHash = "sha256-XksCJ9b5NDIutwqnWP63R2udp/Y5qkkgo2a4TPUi0Z4=";
> +  vendorHash = "sha256-A+y63w+sEleXFh4ZHgFo1IhsQ2KhqqKW4vRPi393atI=";
>  
>    # if using webUI build it
>    # use env because of https://github.com/NixOS/nixpkgs/issues/358844

please remove this comment if env is no longer needed; and I'd also like either a pointer at the fix (that issue ended closed with a draft PR not merged...) or some reassurance that it works, the automated tests don't check the webui iirc -- did it work?
