From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:18:41 +0000
Message-ID: <470575.rc2715627791@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3690932967@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3690932967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715627791
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +        5
> +        6
> +        7
> +        8
> +        9
> +      ];
> +      description = "The workspace numbers or 'tags'.";
> +      example = lib.literalExpresion " [ 1 ]; ";

```suggestion
      example = lib.literalExpresion "[ 1 ]";
```
Also not sure this even needs to be a literal expr, the default renderer looks good enough IMO
