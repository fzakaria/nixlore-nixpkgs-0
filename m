From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Thu, 25 Jun 2026 20:10:11 +0000
Message-ID: <522341.rc3477342926@nixpkgs.nixlore.dev>
In-Reply-To: <522341.rc3425745166@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev> <522341.rc3425745166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#discussion_r3477342926
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-xdg-autostart.nix b/nixos/tests/systemd-xdg-autostart.nix
> @@ -0,0 +1,297 @@
> [...]
> +    { lib, ... }:
> +    {
> +      name = "systemd-xdg-autostart-basic";
> +      meta.maintainers = [ lib.maintainers.limwa ];
> +
> +      nodes.machine =
> +        { pkgs, ... }:
> +        let

I agree that it's hard to spot the differences, but I don't really know what else I can move to common :sweat_smile: 

Maybe set `xdg.autostart.enable = lib.mkDefault true;`?
