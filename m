From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Wed, 09 Sep 2026 09:51:44 +0000
Message-ID: <525356.rc3966990807@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3912989992@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3912989992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3966990807
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    impacket
> +    platformdirs
> +    psutil
> +    requests
> +    toml
> +  ];
> +
> +  propagatedBuildInputs = [

Yes your right. Thanks for your deep look inside this.    
I will add `feroxbuster`, which I forgot, because it is already installed in my system.    
I also add `dig`, `nfs-utils` and `openldap`.    
But I don't really know if `rpcclient` and `thc-hydra` should be added.    
These commands will not be executed by autorecon, they will only be written in a file and the user can then execute them manual if he wants to.
