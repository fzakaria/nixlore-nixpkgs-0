From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dms-shell, dsearch, dgop, dms-greeter: init packages and NixOS modules
Date: Wed, 03 Dec 2025 22:25:04 +0000
Message-ID: <467407.rc2586807687@nixpkgs.nixlore.dev>
In-Reply-To: <467407.rc2586689676@nixpkgs.nixlore.dev>
References: <467407@nixpkgs.nixlore.dev> <467407.rc2586689676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467407#discussion_r2586807687
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -0,0 +1,262 @@
> [...]
> +      createHome = true;
> +      group = "dms-greeter";
> +      extraGroups = [ "video" ];
> +    };
> +
> +    security.pam.services.dms-greeter = { };
> +
> +    hardware.graphics.enable = true;

You're right
