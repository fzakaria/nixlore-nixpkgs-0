From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 17 Sep 2025 17:28:51 +0000
Message-ID: <443747.rc2356236133@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2356236133
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gophernicus.nix b/nixos/modules/services/misc/gophernicus.nix
> @@ -0,0 +1,223 @@
> [...]
> +      default = { };
> +      example = {
> +        u = "gopher_stuff";
> +        w = 80;
> +        np = true;
> +        nx = true;
> +      };
> +    };

The [Gophernicus README](https://github.com/gophernicus/gophernicus)  specifies that you should set a hostname with `-h`, so this should probably be one of the explicitly defined/listed config options
