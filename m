From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 05:53:19 +0000
Message-ID: <470575.rc2702144319@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3675238873@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3675238873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702144319
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +        default = "monospace";
> +        example = "JetbrainsMono NF";
> +      };
> +      size = mkOption {
> +        type = types.int;
> +        default = 10;
> +        example = 12;
> +        description = ''The font size'';

```suggestion
        description = "The font size.";
```
Another nitpick, using `''` on a single line looks weird. Same with the `file`/`package` descriptions and a few other things.
