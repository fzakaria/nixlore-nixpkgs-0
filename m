From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.vicious: 2.6.0 -> 2.7.1, build with luarocks
Date: Sun, 31 May 2026 20:19:47 +0000
Message-ID: <525665.rc3330874899@nixpkgs.nixlore.dev>
In-Reply-To: <525665.rc3329966203@nixpkgs.nixlore.dev>
References: <525665@nixpkgs.nixlore.dev> <525665.rc3329966203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525665#discussion_r3330874899
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1300,6 +1300,25 @@ in
>      '';
>    };
>  
> +  vicious = prev.vicious.overrideAttrs (old: {
> +    postInstall = ''

Thanks for the info :pray: 

I've just pushed the removal of the `lib` symlink. Could you please test again?
