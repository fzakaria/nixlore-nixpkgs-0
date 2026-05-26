From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.29 -> 0.0.31
Date: Tue, 26 May 2026 05:46:04 +0000
Message-ID: <524309.rc3301483991@nixpkgs.nixlore.dev>
In-Reply-To: <524309.rc3301351098@nixpkgs.nixlore.dev>
References: <524309@nixpkgs.nixlore.dev> <524309.rc3301351098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524309#discussion_r3301483991
X-GitHub-Login: coolGi69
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

Nevermind, I see that [you've already looked into nix-update](https://github.com/Mic92/nix-update/issues/302), and the [pr mentioned in your issue](https://github.com/NixOS/nixpkgs/pull/353526) has gone stale.\
I'll just revert this change as I doubt there is any fixes I could do atm. Ty for looking into this a long time ago!, sad that there aren't any new updates to this issue :smiling_face_with_tear:.
