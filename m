From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Wed, 04 Feb 2026 10:48:27 +0000
Message-ID: <482632.rc2763374623@nixpkgs.nixlore.dev>
In-Reply-To: <482632.rc2759696769@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev> <482632.rc2759696769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#discussion_r2763374623
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
> @@ -1,50 +1,59 @@
> [...]
> +    export HAVE_QT6=1
> +    export HAVE_PNG=1
> +    export HAVE_CURL=1
> +    export HAVE_EXPAT=1
> +    export HAVE_ZLIB=1
> +  '';
>  
> -  pythonImportsCheck = [ "klayout" ];

I added it again.
