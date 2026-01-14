From: "vidhanio" <vidhanio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: Disable client side decorations by default
Date: Wed, 14 Jan 2026 19:11:19 +0000
Message-ID: <478883.rc2691704259@nixpkgs.nixlore.dev>
In-Reply-To: <478883.patch.13726c5d312e@nixpkgs.nixlore.dev>
References: <478883@nixpkgs.nixlore.dev> <478883.patch.13726c5d312e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478883#discussion_r2691704259
X-GitHub-Login: vidhanio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -40,7 +40,10 @@ in
> [...]
>        type = lib.types.listOf lib.types.str;
> -      default = [ "-s" ];
> +      default = [
> +        "-s"
> +        "-d"
> +      ];
>        example = lib.literalExpression ''
>          [ "-s" "-m" "last" ]

add `"-d"` to the example as well, it is usually what the user wants
