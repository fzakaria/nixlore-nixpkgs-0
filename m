From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Fri, 13 Feb 2026 13:07:59 +0000
Message-ID: <470575.rc2804138673@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3797200608@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3797200608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2804138673
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm/module.nix b/nixos/modules/services/x11/window-managers/dwm/module.nix
> @@ -0,0 +1,612 @@
> [...]
> +      ];
> +    };
> +
> +    key = {
> +      useDefault = mkOption {
> +        type = types.bool;
> +        default = true;
> +        example = lib.literalExpresion false;

```suggestion
        example = false;
```
Same as in the previous review, `literalExpression` is only for strings when you want special formatting/comments in the example. This also still isn't the only place where it's still used incorrectly
