From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dolibarr: support PostgreSQL + H2O
Date: Mon, 06 Oct 2025 16:13:16 +0000
Message-ID: <449173.rc2407253462@nixpkgs.nixlore.dev>
In-Reply-To: <449173.patch.401e2b5e843b@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev> <449173.patch.401e2b5e843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173#discussion_r2407253462
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dolibarr.nix b/nixos/tests/dolibarr.nix
> @@ -3,58 +3,84 @@
> [...]
> +          database.type = "postgresql";
> +        };
> +
> +        networking.firewall.allowedTCPPorts = [ 80 ];
>        };
> +  };
> +
> +  testScript = # python

hide whitespace help here as it’s largely indentation
