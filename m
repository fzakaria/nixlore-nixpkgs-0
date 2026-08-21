From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 18:02:47 +0000
Message-ID: <544393.rc3832535466@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3820790685@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3820790685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3832535466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,181 @@
> [...]
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      example = {
> +        MESA_VK_DEVICE_SELECT = "10de:25a2!";
> +      };
> +      description = ''
> +        Environment variables set for Moonshine and inherited by launched
> +        applications.

moonshine itself has it, xwayland already does not and then bwrap, steam, etc. also not.
