From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Fri, 01 Aug 2025 16:59:19 +0000
Message-ID: <430136.rc2248446144@nixpkgs.nixlore.dev>
In-Reply-To: <430136.rc2248250330@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.rc2248250330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2248446144
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conman.nix b/nixos/modules/services/misc/conman.nix
> @@ -0,0 +1,101 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable the conman Console manager.
> +
> +          Either `configFile` or `config` must be specified.
> +        '';
> +      };

Changed
