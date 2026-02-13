From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Fri, 13 Feb 2026 13:06:50 +0000
Message-ID: <470575.rc2804134379@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3797200608@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3797200608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2804134379
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm/module.nix b/nixos/modules/services/x11/window-managers/dwm/module.nix
> @@ -0,0 +1,612 @@
> [...]
> +      example = {
> +        class = "Gimp";
> +        instance = null;
> +        title = null;
> +        tagsMask = 0;
> +        isFloating = true;
> +        monitor = -1;
> +      };

The type is `listOf (submodule ...)`, this example is incorrect. I'd probably just delete this and make the `default` an `example`
