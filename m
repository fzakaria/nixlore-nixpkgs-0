From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:34:48 +0000
Message-ID: <470416.rc2952772527@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952772527
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goupile.nix b/nixos/modules/services/web-apps/goupile.nix
> @@ -0,0 +1,172 @@
> [...]
> +          ];
> +          # To enable encryption and let let's encrypt take care of certificate
> +          forceSSL = true;
> +          enableACME = true;
> +        }
> +      '';
> +      description = "Extra configuration for the nginx virtual host of Goupile.";
> +    };

Now I think this part can simply be removed?  This is because users can set up nginx config directly.  The only thing we need is `cfg.hostName`.
