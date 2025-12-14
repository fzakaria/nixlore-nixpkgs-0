From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: init module
Date: Sun, 14 Dec 2025 03:05:13 +0000
Message-ID: <453406.rc2616674948@nixpkgs.nixlore.dev>
In-Reply-To: <453406.rc2479765780@nixpkgs.nixlore.dev>
References: <453406@nixpkgs.nixlore.dev> <453406.rc2479765780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453406#discussion_r2616674948
X-GitHub-Login: SuperSandro2000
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

Of course it should be inside the config lib.mkIf. I just want to avoid the assertion.
