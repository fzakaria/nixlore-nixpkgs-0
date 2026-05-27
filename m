From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Wed, 27 May 2026 16:53:53 +0000
Message-ID: <522847.rc3312423641@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3307775232@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3307775232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3312423641
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -307,7 +309,7 @@ pipe
>          crossMingw
>          ;
>  
> -      inherit (callFile ./common/dependencies.nix { })
> +      inherit (callFile ./common/dependencies.nix { inherit is13; })

Hi, I’ve updated it to match the arguments style.
