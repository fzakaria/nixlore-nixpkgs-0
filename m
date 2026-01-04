From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 04 Jan 2026 20:01:48 +0000
Message-ID: <472353.rc2659894195@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2654837174@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2654837174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2659894195
X-GitHub-Login: zSuperx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server-options.nix b/nixos/modules/services/networking/bore/server-options.nix
> @@ -0,0 +1,54 @@
> [...]
> +        IP address to bind to, clients must reach this.
> +      '';
> +    };
> +
> +    bind-tunnels = mkOption {
> +      type = str;
> +      default = config.bind-addr;
> +      defaultText = "bind-addr";

I see, I have used this in the repl before to debug _where_  an option was set, but I forgot that it's part of `_module.args`. Thanks!
