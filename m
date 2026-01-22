From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:41:44 +0000
Message-ID: <470575.rc2715689438@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3690932967@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3690932967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715689438
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +        example = lib.literalExpresion false;
> +        description = "1 means respect size hints in tiled resizals.";
> +      };
> +      lockfullscreen = mkOption {
> +        type = types.bool;
> +        default = true;
> +        example = lib.literalExpresion false;
> +        description = "1 will force focus on the fullscreen window.";

```suggestion
        description = "Whether to force focus on the fullscreen window.";
```
Same with `resizehints`
