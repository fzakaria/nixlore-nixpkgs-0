From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraftServers: move to by-name
Date: Mon, 11 May 2026 21:11:19 +0000
Message-ID: <512168.rc3222172856@nixpkgs.nixlore.dev>
In-Reply-To: <512168.patch.2d2cc102be9f@nixpkgs.nixlore.dev>
References: <512168@nixpkgs.nixlore.dev> <512168.patch.2d2cc102be9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512168#discussion_r3222172856
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11132,8 +11137,7 @@ with pkgs;
>      enableServer = true;
>    };
>  
> -  minecraftServers = import ../games/minecraft-servers { inherit callPackage lib javaPackages; };
> -  minecraft-server = minecraftServers.vanilla; # backwards compatibility
> +  minecraft-server = pkgs.minecraftServers.vanilla; # backwards compatibility

no need to add `pkgs.` prefix.
