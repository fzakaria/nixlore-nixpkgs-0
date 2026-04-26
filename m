From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sun, 26 Apr 2026 15:41:07 +0000
Message-ID: <513339.rc3143724288@nixpkgs.nixlore.dev>
In-Reply-To: <513339.rc3141970310@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev> <513339.rc3141970310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#discussion_r3143724288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -109,6 +109,12 @@ in
>          "dev"
>        ];
>  
> +      patches = [
> +        # Nix 2.31 stopped including globals.hh from store-api.hh, hiding
> +        # the nix::initLibStore declaration.
> +        ./nixt-nix-2.31-globals.patch
> +      ];

Might be good to do this in another PR?
