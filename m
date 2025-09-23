From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Tue, 23 Sep 2025 06:46:28 +0000
Message-ID: <445224.rc2371321245@nixpkgs.nixlore.dev>
In-Reply-To: <445224.patch.251122b79ca9@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev> <445224.patch.251122b79ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#discussion_r2371321245
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,180 @@
> [...]
> +      example = "Gaming";
> +      description = ''
> +        Which mode to use. See [scx_loader documentation](https://github.com/sched-ext/scx/blob/main/tools/scx_loader/configuration.md)
> +        for details on how to the different modes.
> +      '';
> +    };
> +
> +    scheduler_config = lib.mkOption {

Can we have this in nix and generate a toml expression from it?
