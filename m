From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: init module
Date: Wed, 05 Nov 2025 11:59:28 +0000
Message-ID: <453406.rc2494161714@nixpkgs.nixlore.dev>
In-Reply-To: <453406.rc2479765780@nixpkgs.nixlore.dev>
References: <453406@nixpkgs.nixlore.dev> <453406.rc2479765780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453406#discussion_r2494161714
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        ProtectSystem = "full";
> +        ProtectHome = true;
> +      };
> +    };
> +  };

I have same thing with @ChanningHe, put `virtualisation.docker.enable` inside `mkIf` block of komodo-periphery.
