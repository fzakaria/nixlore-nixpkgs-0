From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 13:58:41 +0000
Message-ID: <544393.rc3822213686@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3820790685@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3820790685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3822213686
X-GitHub-Login: neobrain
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

I'm just launching the terminal through `command`, nothing fancy. It's the simplest I could think of to confirm env var propagation, anyway.
